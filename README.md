> [!IMPORTANT]
> **This is not official MAME.** It's an archival branch of **SailorSat's `new_c139`**, an
> unsubmitted rewrite of MAME's Namco C139 link chip (July 2025), preserved unmodified and made
> buildable. MAME's own README follows below.

## SailorSat's new_c139 (unsubmitted, July 2025)

Namco's 1990s racing and arcade games link their boards through a serial chip, the C139 (and its
successor, the C422): cabinets for multiplayer, and multi-screen cabinets like Ridge Racer Full
Scale. Ariane Fugmann (SailorSat) submitted a C139 emulation to MAME as
[pull request #13867](https://github.com/mamedev/mame/pull/13867) in June 2025. She then measured a
real C139 chip with an Arduino test rig and rewrote the device from those measurements, adding
System 23. **That rewrite was never submitted or put in any MAME branch**; it exists only as loose
files in her [C139 repository](https://github.com/SailorSat/C139). This branch puts those files,
unmodified, on the source she wrote them against, so anyone can build and try them.

| | |
|---|---|
| Source | [`SailorSat/C139`](https://github.com/SailorSat/C139) `new_c139/`, commit `00b6066` (1 Jul 2025) |
| Applied on | her PR #13867 head `78d023cd165` (MAME `72927ea02de`, 21 Jun 2025, between 0.277 and 0.278) |
| Import | one commit, files byte-for-byte (tag `ss-new-original`) |
| Systems | Namco System 2, 21, 22 / Super 22 (from the PR) and **System 23** (new) |
| Status | Work in progress, never reviewed. In our test, Ridge Racer Full Scale's side screens don't start (her PR version does) |
| Provenance | [`docs/ss-link/`](docs/ss-link/README.md) |

| Game | Setup | Launch |
|---|---|---|
| Ridge Racer Full Scale (`ridgeracf`) | 3 screens: left, center, right | `./ss-link.sh ridgeracf` |
| Ridge Racer 2 (`ridgera2`), Rave Racer (`raverace`) | 2 players | `./ss-link.sh ridgera2` |
| Driver's Eyes (`driveyes`) | 3 screens in one MAME instance | `./namcoc139 driveyes` |
| Other C139/C422 games (Final Lap, Ace Driver, Final Furlong, Motocross Go!, ...) | N linked instances; set each cabinet's number in the game's test menu | `./ss-link.sh <game> <N>` |

### Build and run

```sh
make SUBTARGET=namcoc139 SOURCEFILTER=src/mame/namcoc139.flt NOWERROR=1
# put your ROM zips in roms/
./ss-link.sh ridgeracf               # Windows: ss-link.bat ridgeracf
```

Each window shows its role ("LEFT", "PLAYER 2", ...) for its first 10 seconds. Per-instance
settings live in `ss-link-data/`. Run `./ss-link.sh --help` for options.

### What's hers and what isn't

- **Hers:** her PR's two commits (unchanged, same hashes) and the imported `new_c139` files:
  `src/mame/namco/namco_c139.cpp/.h` and `namcos23.cpp`.
- **Not hers:** the launchers, role overlay and `ridgeracf` DIP presets, a build filter, release
  packaging, and these docs. MAME's own CI workflows are removed. Each is listed in
  [`docs/ss-link/README.md`](docs/ss-link/README.md). None touches her code.
- **Related:** her submitted version, packaged the same way:
  [`namco-c139-ss-pr13867`](../../tree/namco-c139-ss-pr13867). John Bennett's earlier link-up, which
  hers builds on: [`namco-c139-jb`](../../tree/namco-c139-jb).

---


# MAME

## What is MAME?

MAME is a multi-purpose emulation framework.

MAME's purpose is to preserve decades of software history. As electronic technology continues to rush forward, MAME prevents this important "vintage" software from being lost and forgotten. This is achieved by documenting the hardware and how it functions. The source code to MAME serves as this documentation. The fact that the software is usable serves primarily to validate the accuracy of the documentation (how else can you prove that you have recreated the hardware faithfully?). Over time, MAME (originally stood for Multiple Arcade Machine Emulator) absorbed the sister-project MESS (Multi Emulator Super System), so MAME now documents a wide variety of (mostly vintage) computers, video game consoles and calculators, in addition to the arcade video games that were its initial focus.

## Where can I find out more?

* [Official MAME Development Team Site](https://www.mamedev.org/) (includes binary downloads, wiki, forums, and more)
* [MAME Testers](https://mametesters.org/) (official bug tracker for MAME)

### Community

* [MAME Forums on bannister.org](https://forums.bannister.org/ubbthreads.php?ubb=cfrm&c=5)
* [r/MAME](https://www.reddit.com/r/MAME/) on Reddit
* [MAMEWorld Forums](https://www.mameworld.info/ubbthreads/)

## Development

![Alt](https://repobeats.axiom.co/api/embed/8461d8ae4630322dafc736fc25782de214b49630.svg "Repobeats analytics image")

### CI status and code scanning

[![CI (Linux)](https://github.com/mamedev/mame/workflows/CI%20(Linux)/badge.svg)](https://github.com/mamedev/mame/actions/workflows/ci-linux.yml) [![CI (Windows](https://github.com/mamedev/mame/workflows/CI%20(Windows)/badge.svg)](https://github.com/mamedev/mame/actions/workflows/ci-windows.yml) [![CI (macOS)](https://github.com/mamedev/mame/workflows/CI%20(macOS)/badge.svg)](https://github.com/mamedev/mame/actions/workflows/ci-macos.yml) [![Compile UI translations](https://github.com/mamedev/mame/workflows/Compile%20UI%20translations/badge.svg)](https://github.com/mamedev/mame/actions/workflows/language.yml) [![Build documentation](https://github.com/mamedev/mame/workflows/Build%20documentation/badge.svg)](https://github.com/mamedev/mame/actions/workflows/docs.yml)  [![Coverity Scan Status](https://scan.coverity.com/projects/5727/badge.svg?flat=1)](https://scan.coverity.com/projects/mame-emulator)

### How to compile?

If you're on a UNIX-like system (including Linux and macOS), it could be as easy as typing

```
make
```

for a full build,

```
make SUBTARGET=tiny
```

for a build including a small subset of supported systems.

See the [Compiling MAME](http://docs.mamedev.org/initialsetup/compilingmame.html) page on our documentation site for more information, including prerequisites for macOS and popular Linux distributions.

For recent versions of macOS you need to install [Xcode](https://developer.apple.com/xcode/) including command-line tools and [SDL 2.0](https://github.com/libsdl-org/SDL/releases/latest).

For Windows users, we provide a ready-made [build environment](http://www.mamedev.org/tools/) based on MinGW-w64.

Visual Studio builds are also possible, but you still need [build environment](http://www.mamedev.org/tools/) based on MinGW-w64.
In order to generate solution and project files just run:

```
make vs2022
```
or use this command to build it directly using msbuild

```
make vs2022 MSBUILD=1
```

### Coding standard

MAME source code should be viewed and edited with your editor set to use four spaces per tab. Tabs are used for initial indentation of lines, with one tab used per indentation level. Spaces are used for other alignment within a line.

Some parts of the code follow [Allman style](https://en.wikipedia.org/wiki/Indent_style#Allman_style); some parts of the code follow [K&R style](https://en.wikipedia.org/wiki/Indent_style#K.26R_style) -- mostly depending on who wrote the original version. **Above all else, be consistent with what you modify, and keep whitespace changes to a minimum when modifying existing source.** For new code, the majority tends to prefer Allman style, so if you don't care much, use that.

All contributors need to either add a standard header for license info (on new files) or inform us of their wishes regarding which of the following licenses they would like their code to be made available under: the [BSD-3-Clause](http://opensource.org/licenses/BSD-3-Clause) license, the [LGPL-2.1](http://opensource.org/licenses/LGPL-2.1), or the [GPL-2.0](http://opensource.org/licenses/GPL-2.0).

See more specific [C++ Coding Guidelines](https://docs.mamedev.org/contributing/cxx.html) on our documentation web site.

## License

The MAME project as a whole is made available under the terms of the
[GNU General Public License, version 2](http://opensource.org/licenses/GPL-2.0)
or later (GPL-2.0+), since it contains code made available under multiple
GPL-compatible licenses.  A great majority of the source files (over 90%
including core files) are made available under the terms of the
[3-clause BSD License](http://opensource.org/licenses/BSD-3-Clause), and we
would encourage new contributors to make their contributions available under the
terms of this license.

Please note that MAME is a registered trademark of Gregory Ember, and permission
is required to use the "MAME" name, logo, or wordmark.

<a href="http://opensource.org/licenses/GPL-2.0" target="_blank">
<img align="right" width="100" src="https://opensource.org/wp-content/uploads/2009/06/OSIApproved.svg">
</a>

    Copyright (c) 1997-2025  MAMEdev and contributors

    This program is free software; you can redistribute it and/or modify it
    under the terms of the GNU General Public License version 2, as provided in
    docs/legal/GPL-2.0.

    This program is distributed in the hope that it will be useful, but WITHOUT
    ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or
    FITNESS FOR A PARTICULAR PURPOSE.  See the GNU General Public License for
    more details.

Please see [COPYING](COPYING) for more details.
