# SailorSat's Namco C139 link-up: provenance

This folder documents where the link-up code on this branch came from and what
on the branch isn't hers. It is written by the branch maintainer, not by
SailorSat.

## Her pull request

| | |
|---|---|
| Author | Ariane Fugmann (GitHub: [SailorSat](https://github.com/SailorSat)) |
| Pull request | [mamedev/mame #13867](https://github.com/mamedev/mame/pull/13867), "namco_c139: semi working implementation (ASIO, async, threaded)", opened 22 Jun 2025. Open and unreviewed as of Nov 2026 |
| Her branch | [`SailorSat/cabmame` `c139_0277`](https://github.com/SailorSat/cabmame/tree/c139_0277), head `78d023cd165` |
| Her commits | `cee98b95353` "namco_c139: semi working implementation (ASIO, async, threaded)" (22 Jun 2025) and `78d023cd165` "c139: minor improvements" (29 Jun 2025) |
| MAME base | `72927ea02de` (21 Jun 2025), a development snapshot between MAME 0.277 and 0.278; the binary reports `0.277` |
| Files | `src/mame/namco/namco_c139.cpp/.h`, `namcos2.cpp/.h`, `namcos21.cpp`, `namcos21_c67.cpp`, `namcos21_de.cpp`, `namcos22.cpp/.h` |

Her description of the PR:

> - hooked up the c139 to (super) system 2, 21 and 22.
> - this makes 'Driver's Eyes' working.
> - other C139/C422 games are working but the network is highly timing critical (unstable).
>
> ( this is a spin-off of https://github.com/mamedev/mame/pull/13421 )
>
> - this is to be considered a W.I.P.
> i have to do some further testing with the real hardware, as well as check how machines like 'Drivers Eyes' and the 3-screen RidgeRacer cabinets are wired internally.
> initial tests with (super) system 23 games have been done, but that is a topic for a later PR.

**This branch contains her two commits exactly as they are in the pull request,
with the same commit hashes**, so the code and the MAME base are identical to
hers. Git tag `ss-pr13867` marks her last commit.

## What this branch adds (none of it touches her code)

- `ss-link.sh` / `ss-link.bat`: one command per game. Wires instances into a
  ring on ports 15111, 15112, ... using the `-comm_*` options her code reads;
  presets for `ridgeracf` (3 screens), `ridgera2` and `raverace` (2 players),
  and a generic `<game> <N>` mode for other C139 games.
- `scripts/ss-link/cfg/`: `ridgeracf` DIP presets. Her driver leaves the
  screen-select switches labelled "Unknown"; the game reads SW2:1 and SW2:2 to
  decide which screen it is (LEFT: SW2:1 ON, SW2:2 OFF; CENTER: SW2:1 OFF,
  SW2:2 ON, MAME's default; RIGHT: both OFF). The presets set those switches.
- `scripts/ss-link/overlay.lua`: shows each instance's role on screen for the
  first 10 seconds.
- `src/mame/namcoc139.flt`: build filter, so `SUBTARGET=namcoc139` builds just
  the five drivers her PR changes.
- `.github/workflows/release-namcos22.yml` (named to match the workflow on `master`, which GitHub requires for manual runs) and `scripts/release/`: release
  builds. MAME's own CI workflows were removed from this branch so pushes to
  this fork don't run full MAME builds.
- This folder and the README banner.

Build with `NOWERROR=1` so newer compilers' warnings don't stop the build;
it changes no code.

## Tested

On macOS (Nov 2026), `./ss-link.sh ridgeracf`: all three instances connect
(both directions of each ring link established), and the side instances show
side views.

**Known issue: side-screen gaps.** At times the side screens show missing road
and scenery (black areas; in one 70-second attract-mode run, up to 58% of a side
screen's lower half, against at most 11% on the center). This follows the MAME
base, not her code: in our tests, other C139 code (ours) built into this June
2025 tree shows the same gaps at the same moments, and her C139 code on current
MAME (April 2026) doesn't. John Bennett's MAME 0.251 build shows an almost
identical pattern. Part of the black is Full Scale's own wrong textures, which
show on the center screen too. The startup log shows many "TX connect error" lines while the other
instances start; that's her code retrying, and it stops once all are running.
Not tested: Windows and Linux builds, `ss-link.bat`, and games other than
`ridgeracf` (no ROMs).

## Related

- **John Bennett's link-up (2021–2023)**, which her work builds on (her code
  credits him): branch [`namco-c139-jb`](../../../../tree/namco-c139-jb).
  He released his source in Feb 2023 after she asked for it, and later wrote
  that she "did a superb job making the early C139 linkup code I did into
  something decent".
- **Her other versions of the C139 code:**
  - [`SailorSat/C139`](https://github.com/SailorSat/C139) (Jun–Jul 2025): her
    test rig for a real C139 chip (an Arduino sketch), her notes, and
    `new_c139/`, an unsubmitted rewrite based on her hardware measurements,
    with System 23 support.
  - `SailorSat/cabmame` branch `cabmame_0279` (Aug 2025): her combined build
    of all her link work (Sega, Konami, Midway, Namco). Its C139 is the first
    commit of this PR, without the "minor improvements".
- **What reached MAME:** her System 22 cabinet outputs (lamps, LEDs, drive
  board), submitted by another contributor as
  [#14619](https://github.com/mamedev/mame/pull/14619) (Dec 2025). Her C139
  link has not been merged; MAME's C139 is still a stub.
