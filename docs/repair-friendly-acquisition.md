# Friendly Acquisition And Defensive Placement Repair

## User Findings

Combat repair 2 passed the other acceptance areas but failed friendly collective
acquisition. A cold first battle activates only a few melee/ranged troops; the
second battle restores melee while ranged troops idle or attack buildings.
Enemy melee/ranged acquisition was accepted. Defensive construction remains
restricted even though ordinary buildings can be placed outside the old area.

## Regression Evidence

Evidence root: .cache/repair-combat3-20261228-r1/.
New tests executed against the unchanged combat repair 2 native library failed
seven acquisition/round-state cases and ten defensive-placement subcases.
These are fixture results, not a substitute for the user's real battle feedback.

## Repair

- Separate manual siege, automatic pursuit/siege and real manual movement markers.
- Use per-unit native paths for automatic actions, leaving the player queue for
  actual manual commands and preserving accepted enemy movement behavior.
- Search for living units before continuing automatic building intentions.
- Reset custom candidate cache at CActionAI::Initialize, without touching the
  adjacent experience-table pointer at 0x17aea0.
- Remove only rectangle rejection branches in all defensive placement families.
  Native map bounds, footprints, terrain, occupancy and price checks remain.
- Repack unchanged resources as opaque ZIP members; do not open/decode images.

## Candidate And Verification

Candidate: dist/fortress-repair-combat-3.apk.
SHA256: 80844d0c056b7707331dfbb31377c6e4760eae6f383612f6de349b195703bcc9.
48 automated tests, four ASLR bases, ELF validation, signing and APK checks pass.
The original native input, previous APK, rendering and experience sources remain
unchanged. Automated results do not replace first/second-battle user acceptance.
The candidate is installed with a matching fingerprint; a 300-second USB cold
launch observed no process exit or target crash. The published prerelease is
fortress-combat-3-20261228, and the downloaded APK's fingerprint matches.
Placement cases also pass using the original native GetMapGrid bounds checks.

## User Acceptance: 2026-12-28

The user reported no remaining problems after the latest focused retest. The
combat-3 collective friendly acquisition and unrestricted defensive-placement
repairs are accepted on that basis. This statement attributes acceptance to the
user; the agent did not inspect images or navigate the battle visually.

USB verification remains limited to installed identity and bounded cold-launch
process/crash observations, with no screenshots or image access. New one-live-unit
occupancy and full pitch-like corpse fire are separate pending work, specified
in docs/corpse-fire-plan.md. Existing single-corpse burning is not that feature.

## Source Checkpoint

The source checkpoint uses combat-3-accepted-20261228, separate from the earlier
Release tag fortress-combat-3-20261228. The Release APK remains unchanged; source
and APK identities must be verified separately. New mechanics are not included
in the accepted-baseline commit.
