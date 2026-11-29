# John Bennett's Namco link-up: provenance and changes

This folder documents where the link-up code on this branch came from, and
exactly what differs from what John Bennett released.

## The original release

| | |
|---|---|
| Author | John Bennett |
| Release | `MameJB_2_22.zip`, "Namco Linkup build of MAME, 10_2_2023" (10 Feb 2023) |
| Shared at | Arcade Controls forum, "Ridge Racer 2 and Rave Racer link play working in MAME WIP test build" ([thread](https://forum.arcadecontrols.com/index.php?topic=165638.0), [archived copy](http://web.archive.org/web/20240321175634/http://forum.arcadecontrols.com/index.php/topic,165638.0/all.html)) |
| Download | `https://philwip.com/wp-content/uploads/2023/02/MameJB_2_22.zip` |
| Zip SHA-256 | `82c35df925055e260e408b4b81e4b8731956567430956ad7d6c9680ccbe8cd0f` |
| Contents | `jb_build.exe` (Windows build), `Linkup Source Code/` (4 files), 4 `linkup*.bat` launchers, `Readme.txt` |
| MAME base | 0.251. His readme says "Download MAME 0.251 or thereabouts", and his `jb_build.exe` reports version `0.251 (unknown)`, the string a build of the official 0.251 source produces |

His `Readme.txt` and `.bat` files are kept here unmodified (byte-for-byte,
including their original line endings). `jb_build.exe` is not included.

## His source files on this branch

All four files are in `src/mame/namco/` exactly as he released them, applied on
top of the MAME 0.251 release (commit `34e6ec1ef82`, "Bump version to 0.251").
The only difference is line endings: his zip has Windows (CRLF) line endings,
and git stores text files with LF, as MAME's `.gitattributes` requires.

| File | SHA-256 (first 16), as released | SHA-256 (first 16), CRLF → LF = this branch |
|---|---|---|
| `namco_c139.cpp` | `ee2aecebe2e35b57` | `74e228d9570f6d31` |
| `namco_c139.h` | `49a579e9a8591353` | `50ecb5c15a8dc525` |
| `namcos22.cpp` | `02372a9ed542f1d6` | `7771e5b8e2cdedba` |
| `namcos22.h` | `49d4b856a3da776c` | `73c0e1ccef6ecb0f` |

Git tag `jb-original` marks the commit that imported them (`d7ebba694cc`).

## What this branch changes (none of it touches his code)

**Build fixes**, needed to compile MAME 0.251 with current compilers on macOS:

| Commit | Change |
|---|---|
| `c393d107853` | `3rdparty/zlib/zutil.h`: fix `OS_CODE` detection on Apple builds |
| `eadcc8003ef` | `3rdparty/sol2/sol/sol.hpp`: fix `optional<T&>::emplace` for modern Clang |
| `e555de04741` | `src/tools/chdman.cpp`: fix a variable-length-array error on modern Clang |
| `8052c3ffdc5` | `scripts/src/osd/sdl.lua`: add the SDL framework rpath so the binary starts on macOS |
| `5d8ecd0a773` | `src/mame/namcos22.flt`: build filter so `SUBTARGET=namcos22` builds only the System 22 driver |

Build with **`NOWERROR=1`**. Modern Clang warns about two unused variables and
two unused fields in his `namco_c139.cpp/.h`, and MAME normally treats warnings
as errors. Building with `NOWERROR=1` keeps his files unmodified. (An earlier
commit on this branch edited his files to silence the warnings; it was
reverted.)

**Launch conveniences**, outside the emulator:

- `jb-link.sh` / `jb-link.bat`: one command per game. Same ports, cfg/nvram
  folder names and ring order as his `.bat` files. For `ridgeracf` they also
  preset each instance's "PCB (screen) Select" DIP switch.
- `scripts/jb-link/overlay.lua`: shows each instance's role (e.g.
  "LEFT (PCB 1)") on screen for the first 10 seconds.
- `scripts/jb-link/cfg/`: the DIP switch presets.
- CI release workflow and release packaging (`.github/`, `scripts/release/`).

**Known issue:** with the role overlay on, this macOS build of MAME 0.251
crashes when you quit. It's a Lua shutdown bug in 0.251, not the link code,
and settings and NVRAM are saved before it happens. Set
`JB_LINK_LABEL_SECONDS=0` to turn the overlay off.

## Platform note

John Bennett built and tested on Windows. His link code talks through MAME's
`osd_file` socket layer, and on macOS/Linux that layer is a different
implementation, so link timing can differ slightly from what he saw. That's
MAME's code, not his.
