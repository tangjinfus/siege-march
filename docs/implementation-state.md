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
The new first-three bundle implements stages 1-3 as one candidate. Stages 4-6
remain pending; do not claim all six features accepted.
The authoritative repair record is docs/repair-friendly-acquisition.md.

## First-Three Bundle (Implemented, User Acceptance Pending)

- One living unit per tile, corpses excluded; guarded placement/movement, tile
  reservations, overlapping-spawn relocation and legacy-save separation.
- Shared corpse fire: seven seconds per distinct corpse, fixed 150 native burn
  damage at the unit's native cadence, eight-neighbor spread after 0.2 seconds,
  active archer ignition and damage to both living camps.
- Individual XP/leveling, selected-unit information and battle/individual
  statistics; combat never changes external base upgrades.
- Versioned, bounded, checksummed `.f123` save sidecars preserve individual
  progression, statistics, corpses and remaining shared fuel. Native save bytes
  and format remain untouched. Cross-round state is reset separately.
- The original bundle-123-1 passed 83 native/package tests, but user testing
  reported traffic deadlocks and an unreadable fixed information panel. It was
  not accepted. Its source and Release remain available for diagnosis.
- The repaired candidate adds both-camp first-arrival arbitration, 15-pixel
  separation, bounded detours and chain displacement, close bottleneck queues,
  native walking while blocked, and corpse/native-pitch ignition in both directions.
- Its panel uses Chinese labels, colons and actual troop-type names; title drag,
  folding and original game skin are integrated with native touch/UTF-16 text APIs.
  An independent glyph atlas is generated from a vector font, not from image reads.
- 115 native/package tests and four ASLR bases pass. An independent source
  rebuild matches the candidate native. The revised packager's control reproduces
  the retained bundle-123-1 APK fingerprint; the older combat-3 control is retained.
- Current candidate: `dist/fortress-repair-bundle-123-3.apk`, SHA256
  `100efb48d90101855eb0a7ae23462775f99d71b5007946f82de20ed22565191a`.
- Current native SHA256:
  `dbb12f8779bccd647b1480d8bea6f5d07c94353252d09bf7e8632cf5fa36f493`.
- The USB replacement installation and 300-second cold-launch check passed:
  matching APK fingerprint, unchanged process identity and no target crash/ANR.
  No gameplay, images or screenshots are inferred from that process check.
- Release: `fortress-traffic-panel-20261228`; focused retest:
  `docs/traffic-panel-repair.md`; complete scope: `docs/first-three-bundle.md`.
  This is a user-acceptance candidate. Stages 4-6 are not included.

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
  gameplay acceptance. New save/collision/fire behavior now has independent
  native tests; its gameplay and visual acceptance still require the user.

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

- User retest: crowded movement, first/second-round acquisition, mixed corpse/pitch
  chains, live fire damage, panel rendering/input and persistence on the tablet.
- Stage 2 regression: all construction families with new occupancy and loaded saves.
- Stage 6: chapter-local save extensions beyond the implemented `.f123` sidecar.
- Stage 6: coordinate bytes/background tiling constrain physical map merging.
