# Collision And Corpse-As-Pitch Plan

Status: implemented in the first-three bundle, user gameplay acceptance pending.
The accepted combat-3 APK remains unchanged and does not contain these mechanics.
Keep combat-3 as the rollback baseline. Implement separately testable steps and
retain each APK/commit rather than overwriting an accepted artifact.

## Required Behavior

- One tile can contain one living unit. Corpses do not occupy the living slot.
  Cover spawning/batch placement, manual movement and both camps' AI pursuit.
- Waiting units retain a valid target; occupied destinations cause reservation,
  waiting or rerouting, not a return to partial collective target acquisition.
- Corpse fire resembles original pitch in duration, range, tick interval and
  damage. Determine the original values before selecting constants.
- Living friendly and enemy units in the fire's damaging area receive damage.
  Corpses are fuel, not ordinary living combat targets.
- One tile has one shared fire source. If one corpse supplies X seconds, N
  distinct corpses on the same tile supply N * X seconds. Damage remains fixed:
  N * X duration, never N * damage. Do not tick once per corpse.
- Repeated ignition must not count the same corpse's fuel again or indefinitely
  extend its fire. Fuel and emitter state must survive normal update ordering.
- Ignite connected corpse tiles using the original pitch connectivity rule.
  Selecting an archer and clicking a corpse uses the pitch-style flame action
  and active ignition path; keep this separate from normal enemy acquisition.

## Implementation Order

1. Checkpoint and push the accepted combat-3 source/tests/build pipeline.
2. Measure original pitch timing, area, damage and connectivity from text/native
   code. Design shared per-tile fuel state and lifecycle before adding hooks.
3. Implement fire/fuel accounting and both-camp area damage; then connected and
   active ignition. Add native regression tests for each independently.
4. Implement living occupancy/reservation across placement and movement, with
   mass-acquisition and dead-unit release regressions.
5. Build a uniquely named signed APK, verify installed fingerprint and bounded
   USB process/crash behavior, then publish and ask the user to test gameplay.

Do not add fire and collision into the accepted-baseline commit. Existing corpse
code is per-corpse retention/basic arrow ignition/removal with a roughly 3-second
timer, not the required shared fuel pool, chain reaction or area damage system.

## Memory And Lifecycle Constraints

The accepted combat-3 custom siege candidate region ends at 0x17aea0. Addresses 0x17aea0,
0x17aea8, 0x17aeb0 and 0x17aeb8 are XP/projectile metadata, not spare storage.
The accepted baseline declares writable memory through 0x17af00. The bundle
places its globals at 0x17b000 and extends the ELF's declared writable memory;
the shared fire pool is separately allocated and freed across scene transitions.
It does not alias the XP table or corpse burn field.

## Acceptance Cases

| Case | Expected Outcome |
| --- | --- |
| One corpse | Burns for measured X, at fixed damage/range/tick |
| Two/three corpses on one tile | Approximately 2X/3X duration, unchanged damage |
| Friendly/enemy living unit in range | Both camps take the same fixed fire damage |
| Unit outside range or fire exhausted | No residual fire damage |
| Connected corpse tiles | One ignition propagates by pitch connectivity |
| Disconnected corpse tile | Does not ignite without a valid ignition source |
| Repeated arrows/chain revisits | No duplicated fuel or damage emitter |
| Archer manually clicks corpse | Pitch-style flame action and active ignition |
| Living occupancy with corpses present | One living occupant; corpses do not block |
| Crowded first/second battle | Collective acquisition remains correct; waiting is valid |
| Scene reuse/reload | No stale fuel, reservations, dangling pointers or XP corruption |

## Measurements And Open Decisions

- Original pitch values and connectivity were measured from native code:
  seven seconds of fuel; eight neighboring tiles; propagation
  begins after 0.2 seconds; damage 150 at each unit's native burn cadence. The
  existing three-second corpse timer was not original pitch timing.
- Determine original behavior for overlapping fire areas before introducing any
  cross-tile damage rule. Same-tile corpse damage must never stack regardless.
- New deaths on a burning tile add seven seconds once; repeated ignition cannot
  recount the same corpse. Sidecar save restoration and expiry-boundary fuel
  accounting have native regressions; user gameplay acceptance remains pending.
- The agent must never read images, take screenshots, use OCR or blindly tap
  gameplay coordinates. User gameplay feedback is required for visual acceptance.
