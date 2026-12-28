# Traffic And Panel Repair

Status: independently signed candidate, automated and USB checks passed;
user visual/gameplay acceptance pending. The previous bundle-123-1 has known
user-reported traffic and panel defects. Combat-3 remains the accepted rollback.
Old source tags, Releases, APKs and save formats are preserved. Stages 4-6 are
not part of this repair.

## Artifact

- APK: `dist/fortress-repair-bundle-123-3.apk` (48,985,672 bytes).
- APK SHA256: `100efb48d90101855eb0a7ae23462775f99d71b5007946f82de20ed22565191a`.
- Native SHA256: `dbb12f8779bccd647b1480d8bea6f5d07c94353252d09bf7e8632cf5fa36f493`.
- Release: https://github.com/tangjinfus/siege-march/releases/tag/fortress-traffic-panel-20261228
- Download: https://github.com/tangjinfus/siege-march/releases/download/fortress-traffic-panel-20261228/fortress-repair-bundle-123-3.apk
- Source tag: `traffic-panel-source-20261228`.
- Parent source: `c5b73f77b30ee3f0f988a487f381758595dd63e3`.

## Repair Scope

The information panel now displays real native definition-based troop names,
including enemy variants and special units, with Chinese labels and colons.
It reuses the game's three-part unit board, with warm text/header colors, title
dragging, screen clamping and header fold/expand. Panel touches do not issue map
orders. Original native UTF-16 text APIs use a separate panel glyph atlas so
labels absent from the sparse original font are available. Menus do not draw
the panel or consume its touches. Round changes cancel interrupted drags while
retaining panel position.

Traffic changes apply to both friendly and enemy living ground units. Tile
claims compare actual boundary arrival times, with generation UIDs breaking
ties; distant units cannot reserve intermediate tiles. Physical separation
uses a 15-pixel minimum distance on the original 20-pixel tile grid. A leader
can move away from an existing overlap, so a follower does not freeze it.
Native movement/animation still runs when collision adjustment reduces motion.
Opposing units in native attack range enter attack intent instead of mutually
blocking their movement.

Blocked units use cached local detours and approach an unavoidable blocker
within their collision distance. Chains find a complete legal route to an
empty tile before moving from the empty end backwards. Search is bounded to
256 nodes within 12 tiles; it never clips wall corners, displaces wall units
or moves active attackers. If no legal exit exists, no partial chain is moved:
units keep a close queue and wait for space. This is bounded tile/position
collision handling, not an unrestricted rigid-body physics simulation.

Burning corpses ignite neighboring native pitch, and burning native pitch
ignites corpses, including diagonal neighbors. Existing corpse connectivity,
active archer ignition, seven seconds of fuel per corpse, fixed-strength damage
to both camps and compatible `.f123` saves remain in the bundle. Same-tile
corpses increase duration, not damage; repeated arrows do not refill old fuel.
Previously accepted acquisition, ranged chase, formations, unrestricted
construction, rendering and individual progression are regression-tested.

## Verification

Observed: 115 native/package tests pass, comprising 20 lifecycle/XP, 22
targeting/rendering, four placement, two opaque-ZIP, 35 bundle/persistence,
18 traffic/pitch and 14 panel/font checks. Four ASLR bases, relocation and ELF
checks, v1/v2/v3 signatures and ZIP alignment pass. An independently named
current-source native rebuild matches the installed candidate's native hash.
The updated packager's no-new-font control uses the retained bundle-123-1
native and exactly reproduces its APK hash:
`ef978956f8da2ed34e2121f37498d864aef797193b89baaf47de476dbf6176fb`.
The control was not installed.

Observed: replacement installation on the authorized stock ARM64 tablet has
the exact candidate APK hash. A 300-second cold-launch monitor kept the same
process and found no target crash/ANR record. This proves installation identity
and bounded cold-launch survival only. It does not prove battle stability,
absence of gameplay freezes, correct glyph rendering or visual quality.

No screenshots, image reads, OCR, blind coordinate input, uninstall, clear-data
operation or root changes were used. The agent only reads code/text evidence;
the user performs every visual/gameplay check below.

Build evidence: `.cache/stage-1/acceptance/repair-bundle-123-3/`.
Source recheck: `.cache/stage-1/acceptance/repair-bundle-123-verify-2/`.
USB, source, publishing and output audit: `.cache/bundle-123-20261228-r2/`.
Local runtime/evidence directories are not Release attachments.

## Reproduction

Use a fresh unused name:
`python -B tools/build_repair.py --name repair-traffic-panel-local --bundle-123`.
Dependencies include the existing Clang, Android signing tools, Unicorn and
Pillow (verified with 12.3.0 in project-local `.tools/python-libs`).
`tools/panel_font.py` reads only a CJK vector font, defaulting to the Windows
SimSun font. `FORTRESS_PANEL_FONT` can select another installed CJK vector font.
It generates font/atlas buffers directly into the APK, without opening any
existing image. Only the explicitly allowed two new panel-font members are added;
unchanged original assets are copied as opaque compressed ZIP records.

Before every build or validation, resolve all output/cache/temp paths against
the active Git root, including reparse ancestry, and use project-local runtime
directories. Do not overwrite an existing candidate or accepted APK.

## User Acceptance

| Case | Expected Outcome |
| --- | --- |
| Select several friendly and enemy troop types | Correct actual troop-type name, Chinese colon-separated fields, no garbled/missing glyphs |
| Panel appearance, drag and fold/expand | Original-game-styled board, readable text, movable title and compact folded header, no accidental map orders |
| Exit battle, open menus, start a second battle | No panel in menus, interrupted drag cancelled, chosen panel position retained |
| Two and many units converge from different directions | First arrival owns the tile, later arrivals avoid/displace, no living-unit stacking |
| Faster followers behind slower friendly or enemy units | Leaders keep moving, followers use available side routes instead of freezing the group |
| Only one legal passage, then blocker moves or dies | Units queue close to the entrance/blocker, retain walking/targets and resume when space opens |
| Opposing forces meet or converge simultaneously | Attack/chase proceeds at native range; neither side permanently freezes the other |
| Crowded displacement with and without an empty exit | Legal chains move outward; fully enclosed queues wait without wall clipping or partial-chain corruption |
| Corpse fire beside pitch, and burning pitch beside corpses | Ignition propagates in both directions, through connected mixed chains including diagonals |
| One/two/three same-tile corpses and repeated arrows | Roughly 7/14/21 seconds of fuel; fixed damage strength; no refilling consumed fuel |
| Living allies/enemies enter the burning tile | Both camps lose HP; no damage after fuel expires or on neighboring nonburning tiles |
| First and next battles, melee/ranged acquisition, all construction families | Accepted fast collective acquisition/chase and unrestricted legal construction remain intact |
| Actual combat, save/reload and new battle | XP, levels and counters update/restore; fire/corpses restore; new rounds do not inherit stale reservations/statistics |

Report text findings with the troop types, camps, crowd size, map/passage setup
and whether it was the first or a later battle. Screenshots are neither required
nor to be read by the agent.
