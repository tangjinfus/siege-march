# Six-Stage Delivery And Acceptance

## Deliverable

Six cumulative, independently named, signed arm64 APKs for the stock Android
tablet, preserving existing artwork, formations, population limit,
corpse handling, saves and the user-accepted white/red-block rendering repair.
The user requested stages 1-3 as one cumulative candidate. It must pass native
execution tests, ASLR/ELF checks, signing and USB process checks before publishing.
User gameplay acceptance remains distinct from all automated checks.

## Boundaries

- Active writable root: the current Git worktree root.
- All host builds, caches, snapshots and logs stay in this root. No captures.
- Keep apk/, orig/ and existing dist APKs unchanged as inputs/controls.
- Preserve incoming uncommitted changes; no uninstall, clear-data or root.
- Use cmd.exe and contained HOME/TEMP/Java/Android environments, ADB port 5039.
- Only this tablet and com.easytech.fortresshd are authorized device targets.
- Never equate assembly, installation or a quiet crash log with feature acceptance.
- No image reading, screenshots, OCR or blind UI navigation. Gameplay acceptance
  is performed and reported by the user, not inferred from USB logs.

## Acceptance Matrix

| Stage | Scope | Required Behavioral Evidence | Status |
| --- | --- | --- | --- |
| 1 | Safe targeting, pursuit, corpse occupancy, XP/burn separation, projectile lifetimes, no extra friendly keep | Both camps and ranged types acquire live targets, chase, stop at native range and attack; target movement/death, manual orders and walls remain correct; XP never changes burn storage | combat-3 accepted; full collision/fire now in first-three candidate, user retest pending |
| 2 | Legal unrestricted placement, including pitch and traps | Every constructible class can be placed outside the old deployment rectangle; bounds, terrain, occupancy, affordability and save reload still enforced | combat-3 accepted; new occupancy/save interaction in candidate, user retest pending |
| 3 | Individual XP/leveling, selected-unit information, battle statistics | Individual progression and visible information/statistics update on actual damage/kills; no alteration of external base upgrades | Implemented in first-three candidate; user acceptance pending |
| 4 | Group commands, enemy/Boss armies, activation and pursuit | Group orders act on selected live friendly units; enemies activate within 30 cells and pursue globally thereafter; manual orders win and wall units stay put | Pending |
| 5 | Individual lifesteal, mitigation, dodge, fireball, healing | Each ability visibly affects its owner/valid targets, with bounded values/cooldowns and no dead-target resurrection or friendly fire | Pending |
| 6 | Three continuous composite maps, tenfold forces, sectors, victory/defeat, chapter persistence | Connected traversable sectors, correct force count and progression; exact victory/defeat conditions; save/reload restores chapter-local state without cross-chapter contamination | Pending |

## Evidence And Controls

Incoming source snapshots and baseline results are in .cache/six-20261228/.
The user accepted the rendering fix on 2026-12-28; that issue is closed.
Its candidate is dist/fortress-repair-render-1.apk. New stages must retain it.
The default native fixture reads an older stage-1 build; explicitly select the
new build and matching objects when testing, rather than mistaking old results
for a regression in the user-accepted installed build.

## Historical Failed Run: Combat Repair 1

- Active evidence: `.cache/six-acceptance-20261228-r1/`. Incoming sources are
  frozen there under `baseline/`; original inputs and old APKs remain unchanged.
- Observed: the tablet still has `fortress-repair-combat-1.apk`, SHA-256
  `e6fc63d63696f7039800d991b8ffbbedb7836f221a3c5fa31b28b4fef1255c59`.
  See `initial-device.json`; host/device fingerprints match.
- Observed: pressing Start moved friendly ground units, then the process
  crashed at 04:13:54 local time. `s1-crash-buffer.txt` records SIGSEGV in
  `CPathFinder::OpenNote+68`, called by `UnitFindRoad` from injected VA 0x1804f0.
  The native start Y was 114 on a 60-row map. Stage 1 is NOT accepted.
- Inferred from matching disassembly: the new direct enemy path call bypasses
  `UnitMainCore`'s initialization of unit offsets 0x72/0x73. Add a regression
  using poisoned origin bytes and reject out-of-map actors before pursuing.
- These historical failures are retained for diagnosis, not current status.
  Combat repair 3 supersedes this build; its focused retest is accepted below.

## Friendly And Defensive Retest Candidate

User testing of combat repair 2 accepted the other areas but found poor friendly
collective acquisition in a cold first battle, different second-round behavior,
and restricted defensive placement. Combat repair 3 has separate automatic/manual
intents, per-unit automatic paths and round-cache reset, plus all defensive-family
rectangle fixes. 48 automated checks pass. On 2026-12-28 the user reported no
remaining problems in the latest focused first/second-battle and construction
retest. See docs/repair-friendly-acquisition.md. No screenshots or image reading
are allowed in this acceptance workflow.

## Newly Requested Mechanics (Implemented Candidate)

One living unit per tile with corpses excluded; pitch-like connected corpse
ignition; active archer ignition; fixed-strength area fire damaging both camps;
N same-tile corpses providing N * X duration without increased damage. These
are not implemented by combat-3, but are now implemented in the independent
first-three bundle. The initial bundle passed 83 tests but user testing exposed
traffic deadlocks and a fixed unreadable panel; it is not an accepted checkpoint.
The current repair has 115 automated tests and four ASLR bases, both-camp
arrival/collision/detour/queue/chain handling, corpse/native-pitch cross-ignition,
and a game-styled Chinese named-unit panel with drag/fold input.
Its independent native rebuild matches the installed candidate; the updated
packager's control exactly reproduces the previous bundle APK. The earlier
combat-3 control is retained. See docs/traffic-panel-repair.md and
docs/first-three-bundle.md for the pending user
acceptance checklist. Preserve the accepted combat-3 source and Release.

## Target Classification

The target is an offline native C++ game, package com.easytech.fortresshd 1.4.6
(8), ARM64 on an unrooted Android tablet. The owning layer is the original ELF,
with XML/map resource inputs. There is no server-side authority involved in
these gameplay rules. Existing hook callsites and original hashes identify the
supported binary. Java/dex, artwork and original APK inputs remain unchanged.
The build/sign toolchain and Unicorn native tests are available. Live process
maps are not readable on this stock device: installed APK fingerprints and
package-manager ABI evidence are recorded separately, not represented as a
live memory-map verification.
