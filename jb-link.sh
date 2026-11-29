#!/usr/bin/env bash
#
# jb-link.sh - launch John Bennett's Namco System 22 link-up (Feb 2023)
#
# Starts one MAME instance per cabinet/screen, wired exactly like the .bat
# files in John Bennett's MameJB_2_22.zip (see docs/jb-link/original/): same ports,
# same cfg/nvram folder names, same ring order (1 -> 2 -> 3 -> 1).
#
# Conveniences added on top of his .bat files (none change emulation):
#   - one command per game instead of one .bat per instance
#   - ridgeracf: each instance's "PCB (screen) Select" DIP switch is set for you
#   - each screen shows its role ("LEFT (PCB 1)", "PLAYER 2", ...) for the
#     first few seconds (scripts/jb-link/overlay.lua)
#   - per-instance logs in jb-link-logs/
#
# Usage:
#   ./jb-link.sh ridgeracf   Ridge Racer Full Scale, 3 screens (bad-ROM set)
#   ./jb-link.sh ridgera2    Ridge Racer 2, 2 players
#   ./jb-link.sh raverace    Rave Racer, 2 players
#   ./jb-link.sh <game> [extra MAME options...]
#
# Environment:
#   MAME_BIN               MAME binary to run (default: first of ./mamenamcos22,
#                          ./namcos22, ./mame found next to this script)
#   JB_LINK_LABEL_SECONDS  how long the role label stays on screen (default 10;
#                          0 turns the overlay off)
#
# Known issue: with the overlay on, this macOS build of MAME 0.251 crashes on
# quit (a Lua shutdown bug in 0.251, not the link code). Settings and NVRAM
# are saved before it happens. Set JB_LINK_LABEL_SECONDS=0 to avoid it.
#
# Press Ctrl+C in this terminal to close all instances.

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
EXTRA_ARGS=("$@")

if [[ -z "${MAME_BIN:-}" ]]; then
	for candidate in mamenamcos22 namcos22 mame; do
		if [[ -x "$ROOT/$candidate" ]]; then
			MAME_BIN="$ROOT/$candidate"
			break
		fi
	done
fi
if [[ -z "${MAME_BIN:-}" || ! -x "$MAME_BIN" ]]; then
	echo "error: no MAME binary found. Build with:" >&2
	echo "         make SUBTARGET=namcos22 NOWERROR=1" >&2
	echo "       or set MAME_BIN=/path/to/binary" >&2
	exit 1
fi

# Instance table: number|cfg dir|nvram dir|local port|remote port|label|ridgeracf DIP template
# Ports and folder names are copied from John Bennett's linkup*.bat files.
case "$GAME" in
	ridgeracf)
		INSTANCES=(
			"1|cfg|nvram1|15111|15112|LEFT (PCB 1)|ridgeracf-pcb1.cfg"     # linkup1_to_2.bat
			"2|cfg2|nvram2|15112|15113|CENTER (PCB 2)|ridgeracf-pcb2.cfg"  # linkup2_to_3.bat
			"3|cfg3|nvram3|15113|15111|RIGHT (PCB 3)|ridgeracf-pcb3.cfg"   # linkup3_to_1.bat
		)
		;;
	ridgera2|raverace)
		INSTANCES=(
			"1|cfg|nvram1|15111|15112|PLAYER 1|"   # linkup1_to_2.bat
			"2|cfg2|nvram2|15112|15111|PLAYER 2|"  # linkup2_to_1.bat
		)
		;;
	*)
		echo "error: unsupported game '$GAME' (supported: ridgeracf, ridgera2, raverace)" >&2
		exit 1
		;;
esac

# ridgeracf only: make sure the instance's PCB-select DIP switch matches its role.
# Copies the template on first run; afterwards rewrites just the DSW setting so
# any other settings you've changed (key mappings etc.) are kept.
set_ridgeracf_dip() {
	local cfgdir="$1" template="$ROOT/scripts/jb-link/cfg/$2"
	local cfgfile="$cfgdir/ridgeracf.cfg"
	local value
	value="$(sed -n 's/.*tag=":DSW".* value="\([0-9]*\)".*/\1/p' "$template")"
	mkdir -p "$cfgdir"
	if [[ ! -f "$cfgfile" ]]; then
		cp "$template" "$cfgfile"
	elif grep -q 'tag=":DSW"' "$cfgfile"; then
		perl -pi -e 's/(tag=":DSW"[^>]*?\svalue=")\d+"/${1}'"$value"'"/' "$cfgfile"
	elif [[ "$value" == "0" ]]; then
		:  # 0 is the default; MAME leaves default settings out of the file
	elif grep -q '<input>' "$cfgfile"; then
		perl -pi -e 's|(\s*)<input>|$1<input>\n$1    <port tag=":DSW" type="DIPSWITCH" mask="196608" defvalue="0" value="'"$value"'" />|' "$cfgfile"
	elif grep -q '<system name="ridgeracf">' "$cfgfile"; then
		perl -pi -e 's|(\s*)<system name="ridgeracf">|$1<system name="ridgeracf">\n$1    <input>\n$1        <port tag=":DSW" type="DIPSWITCH" mask="196608" defvalue="0" value="'"$value"'" />\n$1    </input>|' "$cfgfile"
	else
		cp "$template" "$cfgfile"
	fi
}

OVERLAY_ARGS=(-autoboot_script "$ROOT/scripts/jb-link/overlay.lua")
[[ "${JB_LINK_LABEL_SECONDS:-10}" == "0" ]] && OVERLAY_ARGS=()

LOG_DIR="$ROOT/jb-link-logs"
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

echo "John Bennett's Namco link-up: $GAME (${#INSTANCES[@]} instances)"
echo "MAME: $MAME_BIN"
echo

for entry in "${INSTANCES[@]}"; do
	IFS='|' read -r num cfgdir nvramdir lport rport label template <<< "$entry"
	if [[ -n "$template" ]]; then
		set_ridgeracf_dip "$ROOT/$cfgdir" "$template"
	fi
	log="$LOG_DIR/$GAME-$num.log"
	echo "  [$num] $label   port $lport -> $rport   cfg=$cfgdir nvram=$nvramdir   log=${log#"$ROOT"/}"
	JB_LINK_LABEL="$label" "$MAME_BIN" "$GAME" -window \
		-cfg_directory "$cfgdir" -nvram_directory "$nvramdir" \
		-comm_localport "$lport" -comm_remoteport "$rport" \
		-comm_localhost 0.0.0.0 -comm_remotehost 127.0.0.1 \
		${OVERLAY_ARGS[@]+"${OVERLAY_ARGS[@]}"} \
		-verbose \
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
