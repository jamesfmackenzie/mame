> [!IMPORTANT]
> **This is not official MAME.** It's an archival branch of **John Bennett's Namco System 22 link-up**
> (February 2023), preserved as he released it. MAME's own 0.251 README follows below.

## John Bennett's Namco link-up (MAME 0.251)

John Bennett got linked Namco System 22 games running in MAME by emulating the Namco C139
serial chip that connects the boards. Each cabinet (or screen) runs as its own MAME instance,
and the instances talk over local network ports. He started in July 2020, released a Windows
build in September 2021, and released his source in February 2023. It was never on GitHub;
this branch puts that source on the MAME version it was written for, so anyone can build it.

| Game | Setup | Launch |
|---|---|---|
| Ridge Racer Full Scale (`ridgeracf`) | 3 screens: left, center, right. This is the original incomplete dump, so textures are wrong | `./jb-link.sh ridgeracf` |
| Ridge Racer 2 (`ridgera2`) | 2 players | `./jb-link.sh ridgera2` |
| Rave Racer (`raverace`) | 2 players | `./jb-link.sh raverace` |

The real Ridge Racer Three Monitor dump (`ridgerac3m`, 2026) is not in MAME 0.251, so it can't
run here. See [`master`](../../tree/master) for current work on that.

### Where it came from

| Date | What | Links |
|---|---|---|
| Jul 2020 | He starts the work and posts progress on UKVAC | [UKVAC thread](https://www.ukvac.com/forum/threads/ridge-racer-full-scale-3-screens.66044/) |
| Sep 2021 | First build, `Mamejb_1.zip`: Windows binary on MAME 0.222, no source | [UKVAC post](https://www.ukvac.com/forum/threads/ridge-racer-full-scale-3-screens.66044/page-2#post-499341) · [download](https://philwip.com/wp-content/uploads/2021/09/Mamejb_1.zip) ([archived](http://web.archive.org/web/20240322045354/https://philwip.com/wp-content/uploads/2021/09/Mamejb_1.zip)) |
| Feb 2023 | **`MameJB_2_22.zip`: his source, ported to MAME 0.251. This branch.** | [Arcade Controls post](https://forum.arcadecontrols.com/index.php?topic=165638.msg1763089#msg1763089) ([archived](http://web.archive.org/web/20240321175634/http://forum.arcadecontrols.com/index.php/topic,165638.0/all.html#msg1763089)) · [download](https://philwip.com/wp-content/uploads/2023/02/MameJB_2_22.zip) ([archived](http://web.archive.org/web/20240322044825/https://philwip.com/wp-content/uploads/2023/02/MameJB_2_22.zip)) |
| Apr 2026 | `RR3_mame.zip`: Windows binary on MAME 0.251 that adds the newly dumped Three Monitor Version (`ridgerac3m`), no source | [YouTube video](https://www.youtube.com/watch?v=GmyMT3oPO-g) · [download](https://drive.google.com/file/d/1LdpdFC1LKzhHaf0oPDM2pCFwEhYuqQUw/view) |

`MameJB_2_22.zip` SHA-256: `82c35df925055e260e408b4b81e4b8731956567430956ad7d6c9680ccbe8cd0f`.
Base: the official [MAME 0.251](https://github.com/mamedev/mame/releases/tag/mame0251) release.
His readme says the link code is unchanged since the previous release. Full provenance, file
hashes and the list of non-JB changes: [`docs/jb-link/`](docs/jb-link/README.md).

### Download or build

Prebuilt binaries for Windows, macOS and Linux, built from this branch:
[jb-r1](../../releases/tag/jb-r1).

```sh
make SUBTARGET=namcos22 NOWERROR=1   # NOWERROR keeps his files unmodified (see docs/jb-link/)
# put your ROM zips in roms/
./jb-link.sh ridgeracf                # Windows: jb-link.bat ridgeracf
```

The launcher starts every instance with the same ports and folders as his original `.bat`
files, sets each `ridgeracf` instance's "PCB (screen) Select" DIP switch, and shows each
window's role ("LEFT (PCB 1)", "PLAYER 2", ...) for its first 10 seconds. Logs go to
`jb-link-logs/`. Run `./jb-link.sh --help` for options.

### What's his and what isn't

- **His:** `src/mame/namco/namco_c139.cpp/.h` and `src/mame/namco/namcos22.cpp/.h`,
  identical to his zip (line endings aside). Git tag `jb-original` marks the import.
  His readme and `.bat` files are in [`docs/jb-link/original/`](docs/jb-link/original/), byte-for-byte.
- **Not his:** four build fixes in MAME's bundled code for modern macOS compilers, a build
  filter, the launchers and role overlay, and release packaging. Each is listed in
  [`docs/jb-link/README.md`](docs/jb-link/README.md). None touches his code.
- **Related:** Ariane Fugmann (SailorSat) built on his code. His Feb 2023 post shares this
  source partly for her ("hope it's of some interest, Sailorsat"), and her work credits him.
  Both of her versions are packaged on this fork the same way:
  - [`namco-c139-ss-pr13867`](../../tree/namco-c139-ss-pr13867): her MAME
    [PR #13867](https://github.com/mamedev/mame/pull/13867) (June 2025, open, unmerged), unmodified
  - [`namco-c139-ss-new`](../../tree/namco-c139-ss-new): her later, unsubmitted rewrite
    (`new_c139`, July 2025), unmodified

---


# **MAME** #

[![Join the chat at https://gitter.im/mamedev/mame](https://badges.gitter.im/Join%20Chat.svg)](https://gitter.im/mamedev/mame?utm_source=badge&utm_medium=badge&utm_campaign=pr-badge&utm_content=badge)

Build status:

| OS/Compiler   | Status        | 
| ------------- |:-------------:| 
| Linux/GCC and clang | ![CI (Linux)](https://github.com/mamedev/mame/workflows/CI%20(Linux)/badge.svg) |
| Windows/MinGW GCC | ![CI (Windows)](https://github.com/mamedev/mame/workflows/CI%20(Windows)/badge.svg) |
| macOS/clang | ![CI (macOS)](https://github.com/mamedev/mame/workflows/CI%20(macOS)/badge.svg) |
| UI Translations | ![Compile UI translations](https://github.com/mamedev/mame/workflows/Compile%20UI%20translations/badge.svg) |
| Documentation | ![Build documentation](https://github.com/mamedev/mame/workflows/Build%20documentation/badge.svg) |

Static analysis status for entire build (except for third-party parts of project):

[![Coverity Scan Status](https://scan.coverity.com/projects/5727/badge.svg?flat=1)](https://scan.coverity.com/projects/mame-emulator)

What is MAME?
=============

MAME is a multi-purpose emulation framework.

MAME's purpose is to preserve decades of software history. As electronic technology continues to rush forward, MAME prevents this important "vintage" software from being lost and forgotten. This is achieved by documenting the hardware and how it functions. The source code to MAME serves as this documentation. The fact that the software is usable serves primarily to validate the accuracy of the documentation (how else can you prove that you have recreated the hardware faithfully?). Over time, MAME (originally stood for Multiple Arcade Machine Emulator) absorbed the sister-project MESS (Multi Emulator Super System), so MAME now documents a wide variety of (mostly vintage) computers, video game consoles and calculators, in addition to the arcade video games that were its initial focus.

How to compile?
===============

If you're on a UNIX-like system (including Linux and macOS), it could be as easy as typing

```
make
```

for a MAME build,

```
make SUBTARGET=arcade
```

for an arcade-only build, or

```
make SUBTARGET=mess
```

for a MESS build.

See the [Compiling MAME](http://docs.mamedev.org/initialsetup/compilingmame.html) page on our documentation site for more information, including prerequisites for macOS and popular Linux distributions.

For recent versions of macOS you need to install [Xcode](https://developer.apple.com/xcode/) including command-line tools and [SDL 2.0](https://www.libsdl.org/download-2.0.php).

For Windows users, we provide a ready-made [build environment](http://mamedev.org/tools/) based on MinGW-w64.

Visual Studio builds are also possible, but you still need [build environment](http://mamedev.org/tools/) based on MinGW-w64.
In order to generate solution and project files just run:

```
make vs2019
```
or use this command to build it directly using msbuild

```
make vs2019 MSBUILD=1
```


Where can I find out more?
=============

* [Official MAME Development Team Site](https://mamedev.org/) (includes binary downloads, wiki, forums, and more)
* [Official MESS Wiki](http://mess.redump.net/)
* [MAME Testers](https://mametesters.org/) (official bug tracker for MAME and MESS)


Contributing
=============

## Coding standard

MAME source code should be viewed and edited with your editor set to use four spaces per tab. Tabs are used for initial indentation of lines, with one tab used per indentation level. Spaces are used for other alignment within a line.

Some parts of the code follow [Allman style](https://en.wikipedia.org/wiki/Indent_style#Allman_style); some parts of the code follow [K&R style](https://en.wikipedia.org/wiki/Indent_style#K.26R_style) -- mostly depending on who wrote the original version. **Above all else, be consistent with what you modify, and keep whitespace changes to a minimum when modifying existing source.** For new code, the majority tends to prefer Allman style, so if you don't care much, use that.

All contributors need to either add a standard header for license info (on new files) or inform us of their wishes regarding which of the following licenses they would like their code to be made available under: the [BSD-3-Clause](http://opensource.org/licenses/BSD-3-Clause) license, the [LGPL-2.1](http://opensource.org/licenses/LGPL-2.1), or the [GPL-2.0](http://opensource.org/licenses/GPL-2.0).

See more specific [C++ Coding Guidelines](https://docs.mamedev.org/contributing/cxx.html) on our documentation web site.


License
=======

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
<img align="right" src="http://opensource.org/trademarks/opensource/OSI-Approved-License-100x137.png">
</a>

    Copyright (C) 1997-2021  MAMEDev and contributors

    This program is free software; you can redistribute it and/or modify it
    under the terms of the GNU General Public License version 2, as provided in
    docs/legal/GPL-2.0.

    This program is distributed in the hope that it will be useful, but WITHOUT
    ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or
    FITNESS FOR A PARTICULAR PURPOSE.  See the GNU General Public License for
    more details.

Please see COPYING for more details.
