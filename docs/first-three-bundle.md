# First-Three Bundle

Status: implemented candidate; gameplay acceptance belongs to the user.
The original bundle-123-1 was reported to have traffic deadlocks and an unreadable
fixed panel. The current repair candidate supersedes it without rewriting old
Releases. See docs/traffic-panel-repair.md for this revision's focused retest.
USB check: passed on the authorized tablet, with matching APK identity,
300 seconds of unchanged process identity and no target crash/ANR record.
Stages 4-6 are not included. The combat-3 accepted Release remains the rollback.

## Artifact And Reproduction

- APK: `dist/fortress-repair-bundle-123-3.apk`.
- Release: `fortress-traffic-panel-20261228`.
- APK SHA256: `100efb48d90101855eb0a7ae23462775f99d71b5007946f82de20ed22565191a`.
- Native SHA256: `dbb12f8779bccd647b1480d8bea6f5d07c94353252d09bf7e8632cf5fa36f493`.
- Build: `python -B tools/build_repair.py --name repair-bundle-local --bundle-123`.
  Select a new unused name; never overwrite an accepted APK.
- USB: `python -B tools/device_stage.py install --apk dist/fortress-repair-bundle-123-3.apk --manifest .cache/stage-1/acceptance/repair-bundle-123-3/build.json --evidence .cache/bundle-123-20261228-r2 --seconds 300`.
  All outputs/runtime paths must pass active-root preflight before execution.

## Combined Scope

- Living occupancy: one living unit per tile, excluding corpses. Placement,
  movement and grid transfers preserve native terrain/bounds rules. Reservations
  block two same-frame transfers; crowded units wait without losing their target.
  Overlapping spawns and old stacked saves relocate to a nearby legal free tile.
  Both camps use first-arrival arbitration, local detours, close bottleneck queues
  and bounded chain displacement. Native walk updates still run while waiting.
- Corpse-as-pitch: one shared fire emitter per tile. Each distinct corpse supplies
  seven seconds, so N corpses supply N * 7 seconds with fixed damage. Repeated
  ignition never recounts consumed fuel; new deaths add fuel once.
- Fire uses the original pitch's eight-neighbor connectivity, 0.2-second spread
  threshold and 150 damage at the living unit's native burn interval. Living
  allies and enemies on a burning tile are damaged; neighboring nonburning tiles
  are outside the damaging area. Native invulnerability is preserved.
  Burning corpse tiles ignite adjacent native pitch; burning native pitch
  ignites adjacent corpses, including diagonals.
- Eligible ground archers can select a corpse tile for the native flame cursor
  and fire-arrow order. Corpses remain excluded from ordinary combat targeting.
- Individual XP and realtime levels remain separate from the burn float. The
  selected-unit overlay exposes camp, level/XP, HP, attack/defense, speed/range,
  damage and kills. Battle counters expose live forces, friendly damage/kills/losses
  and total fire damage. External base upgrade data is not modified by combat.
  The game-styled panel has Chinese labels, colons and actual troop-type names;
  its title can be dragged, and its header folds/expands the body. Menu states
  neither draw it nor consume their touches.
- `.f123` sidecars are bound to the exact original native save digest. They
  preserve individual levels/XP/statistics, corpses and shared remaining fuel
  without changing the original binary save format. Invalid sidecars are ignored.
  State is cleared across new rounds; post-load AI initialization preserves a
  successfully restored sidecar exactly once.

## Automated Evidence

115 tests pass: 20 native lifecycle/XP tests, 22 targeting/rendering tests, four
placement tests, two opaque-ZIP tests, 35 combined collision/fire/progression/
persistence tests, 18 traffic/pitch tests and 14 panel/font tests.
Four ASLR bases, full injected-code relocation checks,
ELF layout, signature verification and ZIP alignment also pass.

The original bundle's same-pipeline control produced the accepted combat-3 native SHA256
`3417d8c993d01f324bcd199d8149f620e9ce53de185ea5515545d893ef07d152` and APK SHA256
`80844d0c056b7707331dfbb31377c6e4760eae6f383612f6de349b195703bcc9` exactly.
The control was not installed over the new candidate.
This revision also repacks the retained bundle-123-1 native through the updated
packager, without the new panel font. Its APK SHA256 exactly reproduces
`ef978956f8da2ed34e2121f37498d864aef797193b89baaf47de476dbf6176fb`.
An independent current-source rebuild reproduces the new candidate native hash.

Current host evidence remains in `.cache/bundle-123-20261228-r2/` and the independently
named `.cache/stage-1/acceptance/repair-bundle-123-3/` build directory. Historical
r1 evidence is retained unchanged. The USB
check proves installation identity and bounded process survival only, not
gameplay correctness, absence of freezes or correct rendering.

## User Acceptance

| Case | Expected Outcome |
| --- | --- |
| Crowded deployment, movement and both camps' pursuit | At most one living unit per tile; corpses do not block; waiting units retain targets |
| Two units and many units converge, including opposing camps | First arrival occupies the tile; ties are deterministic; later arrivals detour or move through a legal bounded displacement chain |
| Faster followers, one-lane entrances and released blockers | Use an available route, queue close to an unavoidable blocker while walking, and resume when the front opens |
| Cold first battle and next battle | Collective melee/ranged acquisition remains fast; chase and native-range attacks work |
| All construction families | Walls, defensive weapons, traps, pitch, towers and ordinary buildings remain placeable outside old deployment areas on legal terrain |
| Archer manually clicks a corpse | Native flame cursor and fire-arrow order ignite that tile |
| One, two and three corpses on one tile | Approximately 7, 14 and 21 seconds of fire; unchanged damage strength |
| Connected and disconnected corpses; repeat arrows | Connected tiles ignite; disconnected tiles stay unlit; repeated arrows do not refill old fuel |
| Mixed corpse/pitch chains in both directions | A burning corpse ignites adjacent pitch and burning pitch ignites adjacent corpses |
| Friendly/enemy units on a burning tile | Both camps lose HP; adjacent nonburning tiles and exhausted fire cause no residual damage |
| Actual damage, kills and selected units | XP/levels, HP and individual/battle counters update; external base upgrades remain unchanged |
| Selected troop and panel input | Correct Chinese troop name and readable colon-separated fields; drag/fold works without issuing map orders; menu has no panel |
| Save, reload and new round | Individual progression, corpses and remaining fuel restore; new rounds do not inherit stale fire/reservations/statistics |
| General regression | No unexpected crash, freeze, rendering blocks or loss of original formations/manual orders |

No screenshots, image reads, OCR, blind coordinate input, uninstall, clear-data
operation or root changes are part of agent acceptance. Report gameplay findings
to identify this candidate, not the unchanged combat-3 baseline.
