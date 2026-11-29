> [!IMPORTANT]
> **This is a fork of MAME, not official MAME.** It's a work-in-progress emulation of the
> **Namco C139** serial link chip, used to run multi-screen **Ridge Racer** cabinets in MAME.
> MAME's own README follows below.

## Namco C139 link-up: three-screen Ridge Racer in MAME

Namco's 1990s arcade games link their boards through a serial chip, the C139: cabinets for
multiplayer, and multi-screen cabinets like Ridge Racer Full Scale and the Ridge Racer Three
Monitor Version. In official MAME the C139 is still a stub, so none of these links work.

**This branch (`master`)** is my C139 implementation on current MAME: a register model of the
chip, links between MAME instances over local TCP, and explicit left/center/right roles. It runs
the **Ridge Racer Three Monitor Version** (`ridgerac3m`, dumped in April 2026) across three
linked instances, plus Ridge Racer Full Scale (`ridgeracf`, an incomplete dump with wrong
textures). Status: three-screen attract mode verified; full gameplay testing and some known
fixes are still to do. Not yet submitted to MAME. Design notes:
[`C139_TECHNICAL_REFERENCE.md`](C139_TECHNICAL_REFERENCE.md).

```sh
make SUBTARGET=namcos22
# put your ROM zips in roms/
bash scripts/release/ridgerac3m-3screen.sh   # set each window's DIP switches on first run (see the script)
```

Test builds: [releases](../../releases) (`test-v0.0.x`).

### Earlier work, preserved

This builds on two people's earlier C139 work. Their code is preserved on this fork, unmodified,
each on the MAME version it was written for, with launchers, docs and release builds:

| Branch | Whose work | What it is | Release |
|---|---|---|---|
| [`namco-c139-jb`](../../tree/namco-c139-jb) | John Bennett | His link-up source (`MameJB_2_22.zip`, Feb 2023), never on GitHub before, on MAME 0.251. Ridge Racer Full Scale, Ridge Racer 2, Rave Racer | [jb-r1](../../releases/tag/jb-r1) |
| [`namco-c139-ss-pr13867`](../../tree/namco-c139-ss-pr13867) | Ariane Fugmann (SailorSat) | Her MAME [pull request #13867](https://github.com/mamedev/mame/pull/13867) (June 2025, open), exactly as submitted. Namco System 2, 21 (Driver's Eyes) and 22 | [ss-pr13867-r1](../../releases/tag/ss-pr13867-r1) |
| [`namco-c139-ss-new`](../../tree/namco-c139-ss-new) | Ariane Fugmann (SailorSat) | Her later, unsubmitted rewrite (`new_c139`, July 2025), based on measurements of a real chip; adds System 23. Work in progress | [ss-new-r1](../../releases/tag/ss-new-r1) |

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

    Copyright (c) 1997-2026  MAMEdev and contributors

    This program is free software; you can redistribute it and/or modify it
    under the terms of the GNU General Public License version 2, as provided in
    docs/legal/GPL-2.0.

    This program is distributed in the hope that it will be useful, but WITHOUT
    ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or
    FITNESS FOR A PARTICULAR PURPOSE.  See the GNU General Public License for
    more details.

Please see [COPYING](COPYING) for more details.
