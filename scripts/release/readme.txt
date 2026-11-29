SailorSat's new_c139 (unsubmitted, July 2025)
=============================================

NOT OFFICIAL MAME. This is MAME built from Ariane Fugmann (SailorSat)'s
unsubmitted rewrite of the Namco C139 link chip ("new_c139", July 2025),
unmodified, on her MAME pull request #13867 that it was written against.
Work in progress: in testing, Ridge Racer Full Scale's side screens don't
start with this version (her PR #13867 version does).

  Her source:       https://github.com/SailorSat/C139 (new_c139/, commit 00b6066)
  Her pull request: https://github.com/mamedev/mame/pull/13867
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

Contents
--------
  namcoc139 / namcoc139.exe  MAME with Namco System 2, 21, 22, Super 22 and 23
  ss-link.sh / ss-link.bat   launchers
  scripts/ss-link/           role overlay and ridgeracf DIP presets
  docs/ss-link/              provenance: where the code came from, what isn't hers
  roms/                      put ROMs here
