# Locking and Rendering Repair

## Deliverable

An independently named, signed arm64 APK for the stock Lenovo TB-J607F.
Friendly ranged units and enemy ground units must acquire living opponents,
pursue them and attack within their own range. Preserve working melee,
manual commands, wall behavior, corpse filtering and existing saved data.
Restore mode-menu and in-game text/icons without replacing artwork.

## Operating Rules

- Active root: the current Git worktree. All host outputs stay here.
- Use cmd.exe, project-local HOME/TEMP and the isolated ADB port 5039.
- Target: authorized stock tablet, package com.easytech.fortresshd, arm64-v8a.
- User approved replacement installation and gameplay acceptance on this
  tablet. Do not uninstall, clear data, enable root or modify other apps.
- Keep orig/ and apk/ read-only. Preserve all incoming uncommitted changes.
- Retain dist/fortress-stage-1.apk and the installed-before APK as controls.
- Do not advance stages 2-6 while these regressions remain unresolved.
- This is a historical diagnosis record. Current acceptance is recorded at
  the end and in docs/repair-friendly-acquisition.md. Do not capture/read images.

## Observed Baseline

- Original APK SHA256: addbc138c32c499cff366c93d0bf599dbf0f1405844b7e415ff4dcabafecf27c.
- Original native SHA256: 910281476839c9272e78077a8b1dc08cbdfbf977dba443328a7cdaebadb3a43f.
- Installed stage-1 APK SHA256: adbba2d6e2e9d972645918d7a7e2b1f48d815a3e79f0b1ad72ff06026f4c051f.
- Stage-1 native SHA256: 1ce192bf034dd94896f94342f8587d577674e36725aea6e7848b2f339363d700.
- The earlier diagnosis recorded white UI blocks while terrain and units rendered.
  This is historical context, not an image inspected in the current workflow.
- APK entry comparison changes only native, map01.map, map01.xml and
  upgradedef.xml. No font, icon or texture asset replacement was found.
- Existing 20 native tests pass. They do not exercise complete auto-target
  acquisition, pursuit or ranged attack-state transitions.
- auto_hook skips every camp except 1. Its global search calls the original
  FindEnemyUnit, which itself selects camp 2 only.
- User reports corpse mis-targeting resolved, friendly melee working and
  friendly ranged acquisition regressed. These are acceptance requirements.
- Live /proc maps are not readable on this unrooted device. The installed
  APK hash and package manager's arm64-v8a choice are verified separately.

Evidence: .cache/stage-1/acceptance/repair-20261228-1/.

## Historical Questions

- Which native change causes white/red UI blocks? Not established yet.
- Does ranged acquisition fail at target selection, pursuit or attack state?
- How can enemy pursuit be added without passing enemy units through the
  player-only command path (PlayerNodeListOrder rejects camp 2)?

## Historical Experiments

1. Same-pipeline package with original native and unchanged replacement
   maps/upgrade XML. Observe a mode menu to isolate the rendering regression.
2. Add regression tests for the complete friendly ranged targeting path,
   moving/dead targets, enemy pursuit, manual commands and wall units.
3. Fix each confirmed mechanism separately, verify ASLR and signatures,
   then install, fingerprint and exercise the exact gameplay cases.

## Status

The user accepted the rendering repair on 2026-12-28. Combat repair 3 preserves
that repair and subsequently passed the user's focused acquisition/construction
retest with no remaining problems reported. The old questions above are retained
as historical context, not current blockers. New collision and full pitch-like
corpse fire remain pending, as specified in docs/corpse-fire-plan.md.
