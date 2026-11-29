> [!IMPORTANT]
> **This is not official MAME.** It's a packaging of **SailorSat's Namco C139 link-up, MAME pull
> request [#13867](https://github.com/mamedev/mame/pull/13867)** (June 2025), unmodified, made easy
> to build and run. MAME's own README follows below.

## SailorSat's Namco C139 link-up (MAME PR #13867)

Namco's 1990s racing games link their boards through a serial chip, the C139: cabinets for
multiplayer, and multi-screen cabinets like Ridge Racer Full Scale. In MAME the C139 has only ever
been a stub. Ariane Fugmann (SailorSat) emulated it properly, with each board running as its own
MAME instance talking over local network ports, and submitted it to MAME as pull request #13867.
It hasn't been reviewed or merged. Her own branch has MAME's stock README and no builds, so this
branch packages it: **her two commits, exactly as in the PR (same commit hashes, same MAME
base)**, plus launchers, docs and release builds.

| | |
|---|---|
| Her pull request | [mamedev/mame #13867](https://github.com/mamedev/mame/pull/13867) |
| Her source (canonical) | [`SailorSat/cabmame`, branch `c139_0277`](https://github.com/SailorSat/cabmame/tree/c139_0277) |
| Her commits | `cee98b95353`, `78d023cd165` (tag `ss-pr13867`) |
| MAME base | `72927ea02de`, 21 Jun 2025 (between 0.277 and 0.278) |
| Systems | Namco System 2, System 21 (incl. Driver's Eyes), System 22 and Super System 22 |
| Provenance | [`docs/ss-link/`](docs/ss-link/README.md) |

**Known issue:** the side screens sometimes show missing road and scenery (black areas where the
center screen draws normally). Our testing traced this to the June 2025 MAME base, not her C139 code:
other C139 code built on this base shows the same gaps, and her code on current MAME doesn't.

Her own summary: "this makes 'Driver's Eyes' working. other C139/C422 games are working but the
network is highly timing critical (unstable). this is to be considered a W.I.P."

| Game | Setup | Launch |
|---|---|---|
| Ridge Racer Full Scale (`ridgeracf`) | 3 screens: left, center, right. The original incomplete dump, so textures are wrong | `./ss-link.sh ridgeracf` |
| Ridge Racer 2 (`ridgera2`), Rave Racer (`raverace`) | 2 players | `./ss-link.sh ridgera2` |
| Driver's Eyes (`driveyes`) | 3 screens in one MAME instance | `./namcoc139 driveyes` |
| Other C139 games (Final Lap, Suzuka 8 Hours, Winning Run, Ace Driver, ...) | N linked instances; set each cabinet's number in the game's test menu | `./ss-link.sh <game> <N>` |

### Build and run

```sh
make SUBTARGET=namcoc139 SOURCEFILTER=src/mame/namcoc139.flt NOWERROR=1
# put your ROM zips in roms/
./ss-link.sh ridgeracf               # Windows: ss-link.bat ridgeracf
```

Each window shows its role ("LEFT", "PLAYER 2", ...) for its first 10 seconds. Per-instance
settings live in `ss-link-data/`. Run `./ss-link.sh --help` for options.

### What's hers and what isn't

- **Hers:** everything in her two commits: `src/mame/namco/namco_c139.cpp/.h` and the System 2,
  21 and 22 drivers it hooks into.
- **Not hers:** the launchers, role overlay and `ridgeracf` DIP presets, a build filter, release
  packaging, and these docs. MAME's own CI workflows are removed. Each is listed in
  [`docs/ss-link/README.md`](docs/ss-link/README.md). None touches her code.
- **Related:** John Bennett's earlier link-up, which hers builds on, is on
  [`namco-c139-jb`](../../tree/namco-c139-jb). Her later, unsubmitted rewrite (`new_c139`) is in
  [SailorSat/C139](https://github.com/SailorSat/C139).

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
