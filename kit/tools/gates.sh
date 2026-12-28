#!/usr/bin/env bash
# Runs every check in tools/gates.conf and prints one line per check. A failing check also prints its last 25 lines.
# Usage: tools/gates.sh [--only <name>] [--full]      --full prints all output
set -u
cd "$(dirname "$0")/.." || exit 2

only=""
full=0
while [ $# -gt 0 ]; do
  case "$1" in
    --only) only="${2:-}"; [ -n "$only" ] || { echo "--only needs a name" >&2; exit 2; }; shift 2 ;;
    --full) full=1; shift ;;
    *) echo "unknown option: $1" >&2; exit 2 ;;
  esac
done

conf=tools/gates.conf
[ -f "$conf" ] || { echo "missing $conf" >&2; exit 2; }

ran=0
failed=0
while IFS= read -r line <&3 || [ -n "$line" ]; do
  case "$line" in ''|'#'*) continue ;; esac
  name="${line%%|*}"
  cmd="${line#*|}"
  if [ "$name" = "$line" ] || [ -z "$cmd" ]; then echo "bad line in $conf: $line" >&2; exit 2; fi
  if [ -n "$only" ] && [ "$only" != "$name" ]; then continue; fi
  ran=$((ran + 1))
  out="$(bash -c "$cmd" 2>&1 </dev/null)"
  rc=$?
  if [ $rc -eq 0 ]; then echo "PASS $name"; else echo "FAIL $name (exit $rc): $cmd"; failed=1; fi
  if [ $full -eq 1 ]; then printf '%s\n' "$out"
  elif [ $rc -ne 0 ]; then printf '%s\n' "$out" | tail -25; fi
done 3< "$conf"

if [ $ran -eq 0 ] && [ -n "$only" ]; then echo "no check named $only in $conf" >&2; exit 2; fi
if [ $ran -eq 0 ]; then echo "no checks ran: add them to $conf" >&2; exit 2; fi
exit $failed
