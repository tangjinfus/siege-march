"""Pack checked freestanding AArch64 object sections without an external linker."""

import io
import re
import struct

from elftools.elf.elffile import ELFFile

FEATURE_BASE = 0x184000
FEATURE_LIMIT = 0x190000
FEATURE_BSS = 0x17B000
FEATURE_BSS_LIMIT = 0x180000
NATIVE_BRANCH = {
    0x653D4, 0x6936C, 0x69568, 0x713AC, 0x6963C, 0x682A0, 0x6BCC8,
    0x7C560, 0x72F74, 0x73014, 0x72F88, 0x47FA0, 0x480F4, 0x73048,
    0x3C300, 0x3C140, 0x3E570, 0x3EDF0, 0x3D440, 0x3C490, 0x75F08,
    0x70BFC, 0x3E250, 0x3FED0, 0x3FDA0, 0x3E300, 0x3AFE0, 0x40080,
    0x3B4E0, 0x3D610, 0x3C080, 0x40370, 0x3CCA0, 0x3E830, 0x3B5F0,
    0x3C900, 0x3E280, 0x3D4E0, 0x3D510, 0x3AFD0, 0x3C210, 0x3E070,
    0x3CDA0, 0x3ECB0, 0x3D7A0, 0x3EA00, 0x6477C, 0x71BB4, 0x70810,
    0x945BC, 0x3F200, 0x3F290, 0x3DF10, 0x3BFC0, 0x3DB00, 0x8B6C8,
    0x3CD20, 0x3C980, 0x3C9F0, 0x475E4, 0x47D18,
}
NATIVE_DATA = {0x149770, 0x1497A8, 0x149990, 0x149EA8, 0x17AEA0, 0x149D90, 0x144400}


def align(value, boundary):
    return (value + boundary - 1) & -boundary


def encode(word, kind, place, target, patch):
    if kind == 274:  # R_AARCH64_ADR_PREL_LO21
        delta = target - place
        assert -(1 << 20) <= delta < (1 << 20)
        return (word & 0x9F00001F) | ((delta & 3) << 29) | (((delta >> 2) & 0x7FFFF) << 5)
    if kind == 299:  # R_AARCH64_LDST128_ABS_LO12_NC
        assert target % 16 == 0
        return (word & 0xFFC003FF) | (((target & 0xFFF) >> 4) << 10)
    return patch.encode_reloc(word, kind, place, target)


def pack(directory, patch, auto_symbols, exp_symbols):
    objects = []
    for name in ("feature_gate", "feature_hook"):
        elf = ELFFile(io.BytesIO((directory / (name + ".o")).read_bytes()))
        assert elf.header["e_machine"] == "EM_AARCH64"
        objects.append((name, elf))
    locations = {}
    cursor = FEATURE_BASE
    sections, code_ranges = [], []
    # Place gateway first so its nineteen entry addresses never depend on C layout.
    for name, elf in objects:
        for index, section in enumerate(elf.iter_sections()):
            if not section["sh_size"] or not section["sh_flags"] & 2:
                continue
            if section["sh_type"] == "SHT_NOBITS":
                continue
            assert not section["sh_flags"] & 1, (name, section.name, "initialized writable section")
            assert section.name.startswith((".text", ".rodata")), (name, section.name)
            cursor = align(cursor, max(4, section["sh_addralign"]))
            locations[(name, index)] = cursor
            sections.append((cursor, section.data()))
            if section["sh_flags"] & 4:
                assert section["sh_size"] % 4 == 0
                code_ranges.append((cursor, cursor + section["sh_size"]))
            cursor += section["sh_size"]
    assert cursor <= FEATURE_LIMIT, hex(cursor)
    bss_end = FEATURE_BSS
    for name, elf in objects:
        for index, section in enumerate(elf.iter_sections()):
            if section["sh_type"] != "SHT_NOBITS" or not section["sh_size"]:
                continue
            assert section["sh_flags"] & 3 == 3
            bss_end = align(bss_end, max(4, section["sh_addralign"]))
            locations[(name, index)] = bss_end
            bss_end += section["sh_size"]
    assert bss_end <= FEATURE_BSS_LIMIT, hex(bss_end)
    globals_ = {}
    for name, elf in objects:
        for symbol in elf.get_section_by_name(".symtab").iter_symbols():
            index = symbol["st_shndx"]
            if symbol.name and isinstance(index, int) and (name, index) in locations:
                if symbol["st_info"]["bind"] in ("STB_GLOBAL", "STB_WEAK"):
                    assert symbol.name not in globals_, symbol.name
                    globals_[symbol.name] = locations[(name, index)] + symbol["st_value"]
    assert globals_["feature_gate"] == FEATURE_BASE
    aliases = {
        "native_meta": patch.CAVE3 + exp_symbols["unit_meta_get"],
        "native_refresh": patch.CAVE2 + auto_symbols["cell_refresh_flags"],
    }
    data = bytearray(align(cursor - FEATURE_BASE, 4))
    for address, content in sections:
        offset = address - FEATURE_BASE
        data[offset:offset + len(content)] = content
    relocations = []
    for name, elf in objects:
        symbols = elf.get_section_by_name(".symtab")
        for rela in elf.iter_sections():
            if rela["sh_type"] != "SHT_RELA" or (name, rela["sh_info"]) not in locations:
                continue
            section_base = locations[(name, rela["sh_info"])]
            for relocation in rela.iter_relocations():
                kind = relocation["r_info_type"]
                assert kind in patch.SUPPORTED_RELOCS | {274, 299}, (name, kind)
                symbol = symbols.get_symbol(relocation["r_info_sym"])
                index = symbol["st_shndx"]
                if isinstance(index, int):
                    assert (name, index) in locations, (name, symbol.name)
                    target = locations[(name, index)] + symbol["st_value"]
                elif symbol.name in globals_:
                    target = globals_[symbol.name]
                elif symbol.name in aliases:
                    target = aliases[symbol.name]
                else:
                    match = re.fullmatch(r"ext_([0-9a-f]+)", symbol.name)
                    assert match, (name, "unknown external", symbol.name)
                    target = int(match[1], 16)
                    allowed = NATIVE_BRANCH if kind in (282, 283) else NATIVE_DATA
                    assert target in allowed, (name, symbol.name, kind)
                target += relocation["r_addend"]
                address = section_base + relocation["r_offset"]
                offset = address - FEATURE_BASE
                assert offset % 4 == 0 and 0 <= offset <= len(data) - 4
                word = struct.unpack_from("<I", data, offset)[0]
                result = encode(word, kind, address, target, patch)
                struct.pack_into("<I", data, offset, result)
                relocations.append(dict(address=address, kind=kind, target=target,
                                        original=word, result=result, symbol=symbol.name))
    descriptor = dict(base=FEATURE_BASE, end=FEATURE_BASE + len(data),
                      bss_start=FEATURE_BSS, bss_end=bss_end, symbols=globals_,
                      code_ranges=code_ranges, relocations=relocations)
    verify(data, descriptor, patch)
    return data, descriptor


def verify(data, descriptor, patch, base=0):
    from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM

    assert base % 4096 == 0
    for relocation in descriptor["relocations"]:
        actual = struct.unpack_from("<I", data, relocation["address"] - FEATURE_BASE)[0]
        assert actual == relocation["result"] == encode(
            relocation["original"], relocation["kind"],
            base + relocation["address"], base + relocation["target"], patch)
    branch_targets = NATIVE_BRANCH | {r["target"] for r in descriptor["relocations"]
                                    if r["kind"] in (282, 283)}
    md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
    for start, end in descriptor["code_ranges"]:
        content = data[start - FEATURE_BASE:end - FEATURE_BASE]
        instructions = list(md.disasm(content, start))
        assert len(instructions) * 4 == len(content), (hex(start), "partial disassembly")
        for instruction in instructions:
            if instruction.mnemonic.startswith("ldr") and "[" not in instruction.op_str:
                raise AssertionError("Feature literal load: " + str(instruction))
            if instruction.mnemonic in ("b", "bl") and instruction.op_str.startswith("#"):
                target = int(instruction.op_str[1:], 16)
                assert any(a <= target < b for a, b in descriptor["code_ranges"]) or target in branch_targets, (
                    hex(instruction.address), hex(target))
