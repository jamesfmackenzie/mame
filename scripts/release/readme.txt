John Bennett's Namco System 22 link-up (MAME 0.251)
====================================================

Not official MAME. This is John Bennett's Namco C139 link-up code, released
as MameJB_2_22.zip on 10 Feb 2023, built unmodified on MAME 0.251 (the
version his readme specifies). Each cabinet or screen runs as its own MAME
instance; the instances talk over local network ports 15111-15113.

Source, provenance and the full list of changes:
  https://github.com/jamesfmackenzie/mame/tree/namco-c139-jb
  docs/jb-link/README.md (in this zip)
His original readme and .bat files are in docs/jb-link/original/.


CONTENTS
--------
  namcos22 / namcos22.exe   MAME 0.251 with John Bennett's link-up
  jb-link.sh / jb-link.bat  Launcher (Linux and macOS / Windows)
  scripts/jb-link/          Launcher support: role overlay, DIP presets
  docs/jb-link/             Provenance; original/ has John Bennett's readme and .bat files
  roms/                     Put your ROM zips here (not included)


SUPPORTED GAMES
---------------
  ridgeracf   Ridge Racer Full Scale    3 screens (left, center, right).
                                        Original incomplete dump, so
                                        textures are wrong.
  ridgera2    Ridge Racer 2             2 players
  raverace    Rave Racer                2 players


RUNNING
-------
  Linux / macOS:   ./jb-link.sh ridgeracf
  Windows:         jb-link.bat ridgeracf

(or ridgera2 / raverace)

One window opens per instance. Each shows its role ("LEFT (PCB 1)",
"CENTER (PCB 2)", "PLAYER 2", ...) for its first 10 seconds. Arrange them
left to right. For ridgeracf the launcher sets each instance's
"PCB (screen) Select" DIP switch on first run.

Linux / macOS: press Ctrl+C in the terminal, or close any window, to stop
all instances. Logs are written to jb-link-logs/.

The instances use the same ports and cfg/nvram folders as John Bennett's
original .bat files (cfg, cfg2, cfg3 and nvram1, nvram2, nvram3).


TROUBLESHOOTING
---------------
  "ROM not found":  put the game's ROM zip in roms/.

  ridgeracf screens show the wrong view:  open the Tab menu in that window,
    Machine Configuration > DIP Switches, and set "PCB (screen) Select":
      LEFT window = Left (PCB 1), CENTER = Centre/Main (PCB 2),
      RIGHT = Right (PCB 3).

  macOS: crash report when quitting:  a known MAME 0.251 Lua shutdown bug,
    triggered by the role label. Your settings are saved first. To avoid it:
      JB_LINK_LABEL_SECONDS=0 ./jb-link.sh ridgeracf

  macOS: "namcos22 cannot be opened because it is from an unidentified
    developer":  right-click namcos22 > Open > Open (first time only).

  Linux: needs the SDL2 runtime libraries
    Ubuntu/Debian:  sudo apt-get install libsdl2-2.0-0 libsdl2-ttf-2.0-0
    Fedora/RHEL:    sudo dnf install SDL2 SDL2_ttf
