# SailorSat's new_c139: provenance

This folder documents where the link-up code on this branch came from and what
on the branch isn't hers. It is written by the branch maintainer, not by
SailorSat.

## What this is

`new_c139` is Ariane Fugmann (GitHub: [SailorSat](https://github.com/SailorSat))'s
rewrite of MAME's Namco C139 serial device, based on measurements she made on a
real C139 chip with an Arduino test rig. **She never submitted it to MAME and
never put it in a MAME branch**: it exists only as loose files in her
[`SailorSat/C139`](https://github.com/SailorSat/C139) repository. This branch
puts those files, unmodified, on the MAME source she wrote them against, so
anyone can build and try them.

| | |
|---|---|
| Source | [`SailorSat/C139`](https://github.com/SailorSat/C139), folder `new_c139/`, commit [`00b6066`](https://github.com/SailorSat/C139/commit/00b606675e132727ed258bf40c9d8b11ce4f85f9) (1 Jul 2025, her last commit there) |
| Files | `new_c139/namco_c139.cpp`, `namco_c139.h`, `namcos23.cpp` → `src/mame/namco/`, byte-for-byte (git tag `ss-new-original`) |
| MAME base | her own MAME pull request [#13867](https://github.com/mamedev/mame/pull/13867) head, `78d023cd165` (29 Jun 2025), itself on MAME `72927ea02de` (between 0.277 and 0.278) |
| Status | Unsubmitted work in progress. Not reviewed by anyone; not tested by her as far as is public |

**Why this base:** her C139 repo holds two copies of the driver side by side.
`old_c139/` is byte-identical to her PR #13867 (she updated both on 29 Jun
2025). `new_c139/` continued from there until 1 Jul 2025. Her
`new_c139/namcos23.cpp` is identical to the PR head's `namcos23.cpp` except for
her 69-line C422 hookup, and her new `namco_c139.h` changes only private
members, so the System 2, 21 and 22 hookups from the PR work unchanged.

## How it differs from her PR

From her notes and code (see her repo's `notes/` and `C139.ino`):

- interrupts follow the 16-mode table she measured on the chip (interrupt on
  transmit or receive, immediate or waiting, sync bit honoured or ignored)
- sync-bit (9th bit) detection on received data
- register masks and mirroring as on the chip, including RX offset never below 0x1000
- 9-bit RAM; transmit and receive delays timed to the 1 or 2 Mbit/s link
- **System 23 / Gorgon** hookup (the C422, a pin-compatible C139 successor):
  Final Furlong, Motocross Go!, Crisis Zone, Time Crisis II, 500 GP and others

Her code comments note game quirks, e.g. "mode c (ridgeracf) has no sync bit
set in data (faulty)".

## What this branch adds (none of it touches her code)

Same packaging as the PR branch,
[`namco-c139-ss-pr13867`](../../../../tree/namco-c139-ss-pr13867):

- `ss-link.sh` / `ss-link.bat`: one command per game, ring on ports 15111...,
  presets for `ridgeracf`, `ridgera2`, `raverace`, generic `<game> <N>` mode
- `scripts/ss-link/`: `ridgeracf` screen DIP presets (SW2:1/SW2:2) and the
  on-screen role overlay
- `src/mame/namcoc139.flt`: build filter for the six drivers involved
  (System 2, 21, 22 and **23**)
- `.github/workflows/release-namcos22.yml` and `scripts/release/`: release
  builds (named to match the workflow on `master`, which GitHub requires for
  manual runs). MAME's own CI workflows are removed.
- this folder and the README banner

Build with `NOWERROR=1` so newer compilers' warnings don't stop the build; it
changes no code.

## Tested (macOS, Nov 2026)

- Builds; 505 games including System 23.
- `./ss-link.sh ridgeracf`: all three instances connect (each ring link
  established both ways), but **the side screens don't start**: the left stays
  black and the right stops at "PARAMETER LOADING..." for the whole run. Her
  PR code passes the same test, so this is a behaviour of this unsubmitted
  version, not of the packaging.
- Not tested: other games (no ROMs), Windows and Linux builds, `ss-link.bat`.

## Related

- Her submitted version: [`namco-c139-ss-pr13867`](../../../../tree/namco-c139-ss-pr13867)
  (MAME PR #13867, packaged the same way).
- John Bennett's earlier link-up, which her work builds on (her code credits
  him): [`namco-c139-jb`](../../../../tree/namco-c139-jb).
- Her C139 link hasn't been merged into MAME; MAME's C139 is still a stub. Her
  System 22 cabinet outputs reached MAME via another contributor's
  [#14619](https://github.com/mamedev/mame/pull/14619) (Dec 2025).
