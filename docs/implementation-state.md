# Staged Implementation State

Deliverable: cumulative, independently named arm64 APKs for the original game.
Install without uninstalling or clearing the tablet. The agent checks native
tests, signatures, installed identity and USB crash/process logs only. The user
owns visual/gameplay acceptance; no screenshots or image reading are allowed.

## Order

1. Dead-target/occupancy fixes, separate XP and burn storage, safe projectile
   attribution, and no automatically generated second friendly keep.
2. Legal placement anywhere for all constructible objects including pitch
   and traps. Keep bounds, terrain, occupancy and cost checks.
3. Individual XP, selected-object information and battle statistics. Combat
   must never modify external base upgrades.
4. Group orders, enemy/Boss armies and activation. Manual orders win. Wall
   units stay on walls. Alert radius 30 cells, then global pursuit.
5. Individual lifesteal, mitigation, dodge, fireball and healing.
6. Three continuous composite maps, tenfold forces, sector progression,
   victory/defeat and chapter-local persistence.

## Observed Baseline

- Project/worktree: the active Git root.
- Target: stock Android arm64 tablet, com.easytech.fortresshd 1.4.6 (8).
- APK SHA256: 934e10878c8e5d50c43122f0580a0d76eb1d36278a500408748f9f54b85a62cb.
- Native SHA256: 539c0bfdee301c6f1b3338e73d7d8740f78bd017682932f02ceda2b583e892a2.
- Original APK SHA256: addbc138c32c499cff366c93d0bf599dbf0f1405844b7e415ff4dcabafecf27c.
- Incoming uncommitted changes preserved. Baseline source/script/native
  copies retained in build/baseline-20261227-stage-sequence.

## Current Checkpoint

Combat repair 3 is installed and published as fortress-combat-3-20261228. On
2026-12-28 the user reported no remaining problems in the latest focused retest
of collective friendly acquisition, first/second-battle ranged behavior and all
defensive construction families. This is user acceptance, not an agent visual
inspection. The other previously accepted behavior remains the baseline.

48 automated tests plus signing/ASLR checks pass. A 300-second USB cold launch
found no target crash. APK SHA256:
80844d0c056b7707331dfbb31377c6e4760eae6f383612f6de349b195703bcc9.
Native SHA256:
3417d8c993d01f324bcd199d8149f620e9ce53de185ea5515545d893ef07d152.

The accepted source is checkpointed separately from the earlier API-created
Release tag. Do not rewrite existing Release tags or overwrite accepted APKs.
Stages 3-6 remain pending; do not claim all six features accepted.
The authoritative repair record is docs/repair-friendly-acquisition.md.

## Next Work (Not Implemented)

- One living unit per tile, corpses excluded, with destination reservation and
  waiting/rerouting across spawning, manual movement and AI pursuit.
- Corpse-as-pitch behavior: connected ignition, active archer ignition, original
  pitch-like range/tick/damage and living friendly/enemy damage.
- One fire emitter per tile: N distinct corpses provide N * X duration, with
  fixed damage and no duplicate fuel counting on repeated ignition.
- Keep these changes separate from the accepted combat-3 source checkpoint.
  Detailed requirements and open measurements: docs/corpse-fire-plan.md.

## Facts and Refutations

- Observed: XP +0x445..447 overlaps burn float +0x444. Use a separate table.
- Observed: original BSS ends at VA 0x17ab78. Injected globals start at
  0x17ab80. Extend declared writable memory instead of relying on tail pages.
- Observed: RemoveUnit 0x69b38 starts with STP. Unit destructor 0x70d74
  starts with ADRP, not STP. Replay the actual instructions.
- Observed: GetGridEnemy accepts camp different from projectile camp; the
  old corpse-arrow hook's equal-camp condition is backwards.
- Observed: GUMR 0x77998 no longer has its sentinel in x2. Reconstruct it
  from map rows. PNL's no-live-unit result must take the original empty path.
- Inferred: retained corpse nodes with flags 0x80 block movement/placement.
  Clear only when no live unit remains, including wall units.
- Observed: bounded combat-3 cold-launch stability and user-reported focused
  gameplay acceptance. Save/reload extension semantics and new collision/fire
  behavior remain unverified and require independent tests.

## Operating Rules

- All caches, logs and builds stay inside the active Git root; no captures.
- Explicit cwd, cmd.exe, project-local HOME/TEMP, isolated ADB port 5039.
- No uninstall, clear-data, unsolicited root changes or device temp files.
- orig/ and apk/ are read-only. Do not overwrite the retained baseline APK.
- No delegation unless explicitly requested. The agent owns execution; the
  user owns visual/gameplay verification.

## Peer Review

Completed discussion c4eedc3edc3487cd4eb3d4c4df9a6c6539e503937b469c9f:
UID must be a generation counter, not a pointer. Test table saturation,
destructor coverage, mixed live/corpse cells, PNL empty paths and register
preservation. Chapter reset and save semantics remain unverified.

## Open Questions

- New occupancy/fire: safe lifecycle, mixed cells, mass combat and persistence.
- Stage 2 follow-up: all UI gates and rectangles restored by existing saves.
- Stage 3/6: compatible extension of original individual save records.
- Stage 6: coordinate bytes/background tiling constrain physical map merging.
