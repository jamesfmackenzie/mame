SailorSat's Namco C139 link-up (MAME pull request #13867)
=========================================================

NOT OFFICIAL MAME. This is MAME built from Ariane Fugmann (SailorSat)'s pull
request #13867 (June 2025), unmodified, on the MAME source it was written
against. It emulates the Namco C139 serial chip that links Namco boards
together, so several MAME instances can run as linked cabinets or screens.

  Her pull request: https://github.com/mamedev/mame/pull/13867
  Her source:       https://github.com/SailorSat/cabmame (branch c139_0277)
  Provenance:       docs/ss-link/README.md (in this zip)

Quick start
-----------
1. Put your ROM zips in roms/
2. Run the launcher:
     macOS/Linux:  ./ss-link.sh ridgeracf      (3 screens)
                   ./ss-link.sh ridgera2       (2 players)
                   ./ss-link.sh raverace       (2 players)
                   ./ss-link.sh <game> <N>     (other C139 games, N instances)
     Windows:      ss-link.bat ridgeracf  (etc.)
3. Driver's Eyes runs all three screens in one instance:
     ./namcoc139 driveyes        (Windows: namcoc139.exe driveyes)

Each window shows its role (LEFT / CENTER / RIGHT / PLAYER n) for its first
10 seconds. Close any window (macOS/Linux) or each window (Windows) to stop.
Per-instance settings are kept in ss-link-data/.

macOS: the first time, right-click namcoc139 and choose Open, because the
binary isn't signed by an identified developer.

Known issue
-----------
The side screens sometimes show missing road and scenery. Testing traced
this to the June 2025 MAME base this is built on, not to her C139 code.

Contents
--------
  namcoc139 / namcoc139.exe  MAME with Namco System 2, 21, 22 and Super 22
  ss-link.sh / ss-link.bat   launchers
  scripts/ss-link/           role overlay and ridgeracf DIP presets
  docs/ss-link/              provenance: where the code came from, what isn't hers
  roms/                      put ROMs here
