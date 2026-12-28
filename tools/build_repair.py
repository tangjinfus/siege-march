#!/usr/bin/env python3
"""Build an isolated repair artifact while retaining all existing stage APKs."""

import argparse
import hashlib
import json
import re
import subprocess
import sys
import time

from project_paths import ROOT, output_path, stage_environment


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--name", required=True)
    parser.add_argument("--render-only", action="store_true")
    parser.add_argument("--bundle-123", action="store_true")
    parser.add_argument("--native-only", action="store_true")
    args = parser.parse_args()
    if not re.fullmatch(r"repair-[a-z0-9-]+", args.name):
        parser.error("name must start with repair- and contain only lowercase letters, digits and hyphens")

    objects = output_path(".tools/" + args.name)
    work = output_path("build/" + args.name)
    evidence = output_path(".cache/stage-1/acceptance/" + args.name)
    native = output_path(work / "lib/arm64-v8a/libfortress-under-siege.so")
    apk = output_path("dist/fortress-" + args.name + ".apk")
    manifest = output_path(evidence / "build.json")
    names = ["assemble-" + n for n in ("hook", "auto_hook", "exp_hook")]
    if args.bundle_123:
        names += ["assemble-feature_gate", "assemble-feature_hook", "bundle-tests", "crowd-tests", "panel-tests"]
    names += ["static-patch"] + ["aslr-" + str(i) for i in range(4)]
    names += ["native-tests", "locking-tests", "placement-tests", "packaging-tests", "package"]
    logs = {name: output_path(evidence / (name + ".txt")) for name in names}
    targets = [objects, work, evidence, native, apk, manifest,
               output_path(work / "unsigned.apk"), output_path(work / "aligned.apk")]
    targets += [output_path(objects / (n + ".o")) for n in ("hook", "auto_hook", "exp_hook")]
    if args.bundle_123:
        targets += [output_path(objects / (n + ".o")) for n in ("feature_gate", "feature_hook")]
        targets += [output_path(objects / "feature.json")]
    targets += list(logs.values())
    for target in targets:
        print("PRECHECK", target, flush=True)
    if apk.exists() or manifest.exists():
        parser.error("artifact already exists; use a new repair name")
    env = stage_environment(1)
    env.update(FORTRESS_TEST_SO=str(native), FORTRESS_TEST_OBJECTS=str(objects))
    env["FORTRESS_BUNDLE"] = "1" if args.bundle_123 else "0"
    objects.mkdir(parents=True, exist_ok=True)
    evidence.mkdir(parents=True, exist_ok=True)
    steps = []

    def run(name, command, timeout):
        started = time.monotonic()
        result = subprocess.run(command, cwd=ROOT, env=env, capture_output=True,
                                text=True, encoding="utf-8", errors="replace", timeout=timeout)
        logs[name].write_text(result.stdout + result.stderr, encoding="utf-8")
        steps.append(dict(step=name, exit=result.returncode,
                          seconds=round(time.monotonic() - started, 3)))
        print(json.dumps(steps[-1]), flush=True)
        if result.returncode:
            print(result.stdout[-4000:] + result.stderr[-6000:], flush=True)
            raise SystemExit(result.returncode)

    clang = r"D:\install\QT\Tools\QtCreator\bin\clang\bin\clang.exe"
    for name in ("hook", "auto_hook", "exp_hook"):
        run("assemble-" + name, [clang, "--target=aarch64-linux-android", "-c",
                                *(["-Wa,-defsym,BUNDLE_FEATURES=1"] if args.bundle_123 else []),
                                "src/" + name + ".s", "-o", str(objects / (name + ".o"))], 30)
    if args.bundle_123:
        run("assemble-feature_gate", [clang, "--target=aarch64-linux-android", "-c",
            "src/feature_gate.s", "-o", str(objects / "feature_gate.o")], 30)
        run("assemble-feature_hook", [clang, "--target=aarch64-linux-android", "-O2", "-c",
            "-ffreestanding", "-fno-common", "-fno-pic", "-fno-pie", "-fno-builtin", "-fno-stack-protector",
            "-fno-unwind-tables", "-fno-asynchronous-unwind-tables", "-fno-jump-tables",
            "-fno-strict-aliasing", "-Wall", "-Wextra", "-Werror",
            "src/feature_hook.c", "-o", str(objects / "feature_hook.o")], 45)
    run("static-patch", [sys.executable, "-B", "tools/patch_arm64.py", "--stage", "1",
                         *(["--bundle-123"] if args.bundle_123 else []),
                         "--objects-dir", str(objects), "--output", str(native)], 45)
    for i, base in enumerate(("0", "0x7000000000", "0x7a00000000", "0x7246800000")):
        run("aslr-" + str(i), [sys.executable, "-B", "tools/verify_reloc_sim.py",
                              *(["--bundle-123"] if args.bundle_123 else []),
                              "--objects-dir", str(objects), "--so", str(native),
                              "--base", base], 30)
    run("native-tests", [sys.executable, "-B", "tests/test_native_stage1.py"], 90)
    if args.render_only:
        command = [sys.executable, "-B", "-m", "unittest", "discover", "-s", "tests",
                   "-p", "test_native_locking.py", "-k", "RenderStateTests", "-v"]
    else:
        command = [sys.executable, "-B", "tests/test_native_locking.py"]
    run("locking-tests", command, 90)
    run("placement-tests", [sys.executable, "-B", "tests/test_native_placement.py"], 90)
    run("packaging-tests", [sys.executable, "-B", "tests/test_raw_repack.py"], 30)
    if args.bundle_123:
        run("bundle-tests", [sys.executable, "-B", "tests/test_native_bundle.py"], 180)
        run("crowd-tests", [sys.executable, "-B", "tests/test_native_crowd.py"], 180)
        run("panel-tests", [sys.executable, "-B", "tests/test_native_panel.py"], 180)
    if args.native_only:
        print("RESULT=native_verified_not_packaged")
        return
    run("package", [sys.executable, "-B", "tools/build_apk.py", "--stage", "1",
                    "--so", str(native), "--output", str(apk), "--work-dir", str(work),
                    *(["--panel-font"] if args.bundle_123 else [])], 180)
    record = dict(name=args.name, status="built_not_installed", render_only=args.render_only,
                  bundle_123=args.bundle_123,
                  native=str(native.relative_to(ROOT)), apk=str(apk.relative_to(ROOT)),
                  native_sha256=hashlib.sha256(native.read_bytes()).hexdigest(),
                  apk_sha256=hashlib.sha256(apk.read_bytes()).hexdigest(), steps=steps)
    manifest.write_text(json.dumps(record, indent=2), encoding="utf-8")
    print(json.dumps(record, indent=2))
    print("RESULT=success")


if __name__ == "__main__":
    main()
