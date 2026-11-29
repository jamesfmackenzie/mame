# John Bennett's Namco link-up: provenance and changes

This folder documents where the link-up code on this branch came from, and
exactly what differs from what John Bennett released. This file is written by the
branch maintainer, not by John Bennett. His own files are in [`original/`](original/),
byte-for-byte as released.

## History

| Date | Event | Source |
|---|---|---|
| 21 Jul 2020 | Starts the UKVAC thread "Ridge Racer Full Scale (3 screens)": "I've been tinkering a bit with MAME, and finally got somewhere" | [UKVAC thread](https://www.ukvac.com/forum/threads/ridge-racer-full-scale-3-screens.66044/) |
| 10 Sep 2021 | Releases `Mamejb_1.zip` (see below) | [UKVAC post](https://www.ukvac.com/forum/threads/ridge-racer-full-scale-3-screens.66044/page-2#post-499341) |
| 20 Sep 2021 | flybynight starts an Arcade Controls thread about it, "Ridge Racer 2 and Rave Racer link play working in MAME WIP test build". It becomes the main discussion thread, and John joins in Oct 2021 | [Arcade Controls thread](https://forum.arcadecontrols.com/index.php?topic=165638.0) ([archived](http://web.archive.org/web/20240321175634/http://forum.arcadecontrols.com/index.php/topic,165638.0/all.html)) |
| 7 Feb 2023 | "Apologies Sailorsat, I know I promised to put the code out there, but I really wanted to port it to the latest MAME and tidy it up." | [post](https://forum.arcadecontrols.com/index.php?topic=165638.msg1763037#msg1763037) ([archived](http://web.archive.org/web/20240321175634/http://forum.arcadecontrols.com/index.php/topic,165638.0/all.html#msg1763037)) |
| 10 Feb 2023 | Releases `MameJB_2_22.zip`: "That's my linkup code ported to the latest MAME ... and in the .zip file is the source code for the files I edited, hope it's of some interest, Sailorsat" | [post](https://forum.arcadecontrols.com/index.php?topic=165638.msg1763089#msg1763089) ([archived](http://web.archive.org/web/20240321175634/http://forum.arcadecontrols.com/index.php/topic,165638.0/all.html#msg1763089)) |
| 12 Apr 2026 | Releases `RR3_mame.zip` (see below) with his video about buying a Three Monitor cabinet: "Try the (rather rough) special version of MAME here" | [YouTube video](https://www.youtube.com/watch?v=GmyMT3oPO-g) |

The 2021 and 2023 zips are hosted on philwip.com, a Bennett family blog (John posts there as
`johnwbennettuk`). The Wayback Machine copies below are byte-identical to the live files
(checked 29 Nov 2026).

## The source release (this branch): `MameJB_2_22.zip`

| | |
|---|---|
| Author | John Bennett |
| Release | "Namco Linkup build of MAME, 10_2_2023" (10 Feb 2023) |
| Download | [`MameJB_2_22.zip`](https://philwip.com/wp-content/uploads/2023/02/MameJB_2_22.zip) ([archived](http://web.archive.org/web/20240322044825/https://philwip.com/wp-content/uploads/2023/02/MameJB_2_22.zip)) |
| SHA-256 | `82c35df925055e260e408b4b81e4b8731956567430956ad7d6c9680ccbe8cd0f` |
| Contents | `jb_build.exe` (Windows build), `Linkup Source Code/` (4 files), 4 `linkup*.bat` launchers, `Readme.txt` |
| MAME base | 0.251. His readme says "Download MAME 0.251 or thereabouts", and his `jb_build.exe` reports version `0.251 (unknown)`, the string a build of the official 0.251 source produces |

His `Readme.txt` and `.bat` files are kept unmodified in [`original/`](original/)
(byte-for-byte, including their original line endings). `jb_build.exe` is not included.

His readme says: "No changes since the last version in the linkup support, but porting to
latest MAME results in better graphics." The earlier release has no source, so this can't
be checked file by file.

## The earlier binary release: `Mamejb_1.zip`

| | |
|---|---|
| Release | 10 Sep 2021, on UKVAC: "folk wanted to have a try of the multiplayer linkup WIP" |
| Download | [`Mamejb_1.zip`](https://philwip.com/wp-content/uploads/2021/09/Mamejb_1.zip) ([archived](http://web.archive.org/web/20240322045354/https://philwip.com/wp-content/uploads/2021/09/Mamejb_1.zip)) |
| SHA-256 | `2e672607bbd9313f4f1ccffb14096b4899fe354f774824df5529e4ab86450294` |
| Contents | A full Windows MAME folder (`Mame221/`) with his `jb_build64.exe` (built 2 Sep 2021, reports `0.222 (unknown)`), the same 4 `linkup*.bat` launchers (dated 9 Sep 2021), and his own cfg/nvram folders. **No source code.** |

His 2023 `.bat` files are identical to the 2021 ones except for the executable name
(`jb_build64` became `jb_build`), so the ports, folders and ring order date from 2021.
Nothing from this release is on the branch, since there is no source to build.

## The later binary release: `RR3_mame.zip`

| | |
|---|---|
| Release | 12 Apr 2026, linked from the description of his video "Part 1. The ridiculous purchase." |
| Download | [`RR3_mame.zip`](https://drive.google.com/file/d/1LdpdFC1LKzhHaf0oPDM2pCFwEhYuqQUw/view) on Google Drive (the Wayback Machine has the page, not the file) |
| SHA-256 | `891bb215ff5ce376dba372ee8673158025d02302487e63634c8b8ce90a66017d` |
| Contents | A full Windows MAME folder with his `rr3_mame.exe` (built 12 Apr 2026, reports `0.251 (unknown)`), `linkup_left`/`centre`/`right.bat`, `Readme.txt` and his own cfg/nvram folders. **No source code.** |

The binary is MAME 0.251 with his link code, plus Ridge Racer Three Monitor Version
(`ridgerac3m`), dumped from the cabinet he bought in April 2026. Its launchers use the same
ports, folders and ring order as the 2023 three-screen setup. Without source, it can't be
told whether the link code itself changed.

His readme says the three-screen hardware isn't a ring: "The real game isn't actually a
network 'loop' - the centre PCB sends data to the left and right and expects nothing back."
And on getting this into MAME: "Sailorsat did a superb job making the early C139 linkup code
I did into something decent, but it's now sat in code review for a year now".

Nothing from this release is on the branch, since there is no source to build.

## Where his work went next

Ariane Fugmann (SailorSat) developed his code further: her MAME pull request
[#13867](https://github.com/mamedev/mame/pull/13867) (June 2025, still open) credits him in
its copyright line, and her later rewrite (`new_c139`, July 2025) was never submitted. Both
are on this fork, unmodified and packaged like this branch:
[`namco-c139-ss-pr13867`](../../../../tree/namco-c139-ss-pr13867) and
[`namco-c139-ss-new`](../../../../tree/namco-c139-ss-new).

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
