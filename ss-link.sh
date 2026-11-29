#!/usr/bin/env bash
#
# ss-link.sh - launch linked MAME instances for SailorSat's Namco C139 link-up
#              (MAME pull request #13867, June 2025)
#
# Starts one MAME instance per cabinet/screen and wires them into a ring over
# local network ports, using the -comm_* options her C139 code reads:
#   instance 1 -> 2 -> ... -> N -> 1   (ports 15111, 15112, ...)
#
# Conveniences only (none change emulation):
#   - one command per game
#   - ridgeracf: each instance's screen DIP switches (SW2:1/SW2:2) are set for you
#   - each screen shows its role ("LEFT", "PLAYER 2", ...) for the first few
#     seconds (scripts/ss-link/overlay.lua)
#   - separate cfg/NVRAM folders per instance in ss-link-data/, logs in ss-link-logs/
#
# Usage:
#   ./ss-link.sh ridgeracf          Ridge Racer Full Scale, 3 screens
#   ./ss-link.sh ridgera2           Ridge Racer 2, 2 players
#   ./ss-link.sh raverace           Rave Racer, 2 players
#   ./ss-link.sh <game> <N>         any other C139 game, N linked instances
#   ./ss-link.sh <game> [N] [extra MAME options...]
#
# Driver's Eyes (driveyes) needs no launcher: MAME runs all three of its
# screens in one instance. Run: ./namcoc139 driveyes
#
# For games other than the presets, each cabinet usually needs its own
# cabinet/car number set in the game's test menu (F2), and link play enabled
# there. See docs/ss-link/README.md.
#
# Environment:
#   MAME_BIN               MAME binary to run (default: ./namcoc139, then ./mame)
#   SS_LINK_LABEL_SECONDS  how long the role label stays on screen (default 10;
#                          0 turns the overlay off)
#   SS_LINK_VERBOSE        1 = run MAME with -verbose (logs every link connect
#                          attempt; expect many "connect error" lines while the
#                          other instances start up)
#
# Press Ctrl+C in this terminal, or close any window, to close all instances.

set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"
cd "$ROOT"

usage() {
	sed -n '2,/^$/s/^# \{0,1\}//p' "$0"
	exit "${1:-0}"
}

[[ $# -ge 1 ]] || usage 1
case "$1" in -h|--help) usage 0 ;; esac
GAME="$1"
shift
COUNT=""
if [[ $# -ge 1 && "$1" =~ ^[0-9]+$ ]]; then
	COUNT="$1"
	shift
fi
EXTRA_ARGS=("$@")

if [[ -z "${MAME_BIN:-}" ]]; then
	for candidate in namcoc139 mame; do
		if [[ -x "$ROOT/$candidate" ]]; then
			MAME_BIN="$ROOT/$candidate"
			break
		fi
	done
fi
if [[ -z "${MAME_BIN:-}" || ! -x "$MAME_BIN" ]]; then
	echo "error: no MAME binary found. Build with:" >&2
	echo "         make SUBTARGET=namcoc139 SOURCEFILTER=src/mame/namcoc139.flt NOWERROR=1" >&2
	echo "       or set MAME_BIN=/path/to/binary" >&2
	exit 1
fi

# Labels and (ridgeracf only) DIP preset per instance, in ring order.
# ridgeracf screen roles come from DIP switches SW2:1 and SW2:2, which the game
# reads at boot (bits 0x10000 and 0x20000 of the DSW port; ON = 0):
#   LEFT   SW2:1 ON,  SW2:2 OFF
#   CENTER SW2:1 OFF, SW2:2 ON   (MAME's default)
#   RIGHT  SW2:1 OFF, SW2:2 OFF
LABELS=()
PRESETS=()
case "$GAME" in
	ridgeracf)
		COUNT=3
		LABELS=("LEFT" "CENTER" "RIGHT")
		PRESETS=("ridgeracf-left.cfg" "ridgeracf-center.cfg" "ridgeracf-right.cfg")
		;;
	ridgera2|raverace)
		COUNT="${COUNT:-2}"
		;;
	driveyes)
		echo "Driver's Eyes runs all three screens in one MAME instance. Run:" >&2
		echo "  $MAME_BIN driveyes" >&2
		exit 1
		;;
	*)
		if [[ -z "$COUNT" ]]; then
			echo "error: no preset for '$GAME'; give the number of linked instances, e.g." >&2
			echo "         ./ss-link.sh $GAME 2" >&2
			exit 1
		fi
		;;
esac
if (( COUNT < 2 || COUNT > 8 )); then
	echo "error: instance count must be 2-8" >&2
	exit 1
fi
for ((i = ${#LABELS[@]} + 1; i <= COUNT; i++)); do
	LABELS+=("PLAYER $i")
done

# Write the preset's DSW settings into the instance's cfg file. Copies the
# preset on first run; afterwards replaces just the DSW lines, so any other
# settings you've changed (key mappings etc.) are kept.
apply_preset() {
	local cfgdir="$1" preset="$ROOT/scripts/ss-link/cfg/$2"
	local cfgfile="$cfgdir/$GAME.cfg"
	mkdir -p "$cfgdir"
	if [[ ! -f "$cfgfile" ]]; then
		cp "$preset" "$cfgfile"
		return
	fi
	local lines
	lines="$(grep 'tag=":DSW"' "$preset" || true)"
	# drop existing DSW settings for SW2:1/SW2:2, then add the preset's (if any)
	perl -ni -e 'print unless /tag=":DSW"[^>]*\smask="(65536|131072)"/' "$cfgfile"
	[[ -z "$lines" ]] && return
	if grep -q '<input>' "$cfgfile"; then
		PRESET_LINES="$lines" perl -pi -e 's|^(\s*)<input>.*$|$&\n$ENV{PRESET_LINES}|' "$cfgfile"
	elif grep -q "<system name=\"$GAME\">" "$cfgfile"; then
		PRESET_LINES="$lines" perl -pi -e 's|^(\s*)<system name="'"$GAME"'">.*$|$&\n$1    <input>\n$ENV{PRESET_LINES}\n$1    </input>|' "$cfgfile"
	else
		cp "$preset" "$cfgfile"
	fi
}

VERBOSE_ARGS=()
[[ "${SS_LINK_VERBOSE:-0}" == "1" ]] && VERBOSE_ARGS=(-verbose)

OVERLAY_ARGS=(-autoboot_script "$ROOT/scripts/ss-link/overlay.lua")
[[ "${SS_LINK_LABEL_SECONDS:-10}" == "0" ]] && OVERLAY_ARGS=()

LOG_DIR="$ROOT/ss-link-logs"
mkdir -p "$LOG_DIR"
PIDS=()

cleanup() {
	trap - INT TERM EXIT
	echo
	echo "Stopping all instances..."
	for pid in "${PIDS[@]}"; do kill "$pid" 2>/dev/null || true; done
	sleep 0.5
	for pid in "${PIDS[@]}"; do kill -KILL "$pid" 2>/dev/null || true; done
	wait 2>/dev/null || true
}
trap cleanup INT TERM EXIT

echo "SailorSat's Namco C139 link-up: $GAME ($COUNT instances)"
echo "MAME: $MAME_BIN"
echo

for ((i = 1; i <= COUNT; i++)); do
	lport=$((15110 + i))
	rport=$((15110 + (i % COUNT) + 1))
	label="${LABELS[$((i - 1))]}"
	datadir="ss-link-data/$GAME-$i"
	if [[ ${#PRESETS[@]} -ge $i ]]; then
		apply_preset "$ROOT/$datadir/cfg" "${PRESETS[$((i - 1))]}"
	fi
	log="$LOG_DIR/$GAME-$i.log"
	echo "  [$i] $label   port $lport -> $rport   data=$datadir   log=${log#"$ROOT"/}"
	SS_LINK_LABEL="$label" "$MAME_BIN" "$GAME" -window \
		-cfg_directory "$datadir/cfg" -nvram_directory "$datadir/nvram" \
		-comm_localport "$lport" -comm_remoteport "$rport" \
		-comm_localhost 0.0.0.0 -comm_remotehost 127.0.0.1 \
		${OVERLAY_ARGS[@]+"${OVERLAY_ARGS[@]}"} \
		${VERBOSE_ARGS[@]+"${VERBOSE_ARGS[@]}"} \
		${EXTRA_ARGS[@]+"${EXTRA_ARGS[@]}"} \
		> "$log" 2>&1 &
	PIDS+=("$!")
	sleep 1
done

echo
echo "All instances started. Close any window or press Ctrl+C here to stop them all."
# exit when the first instance exits, then stop the rest
while :; do
	for pid in "${PIDS[@]}"; do
		kill -0 "$pid" 2>/dev/null || exit 0
	done
	sleep 1
done
