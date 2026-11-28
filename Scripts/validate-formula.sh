#!/usr/bin/env bash
# Validates one formula of this tap.
# Usage: validate-formula.sh [--install] <tap-name> <formula-file>
set -euo pipefail
INSTALL=0
if [ "${1:-}" = "--install" ]; then INSTALL=1; shift; fi
[ $# = 2 ] || { echo "usage: $0 [--install] <tap-name> <formula-file>" >&2; exit 2; }
TAP="$1"
FILE="$2"
[ -f "$FILE" ] || { echo "no such formula file: $FILE" >&2; exit 2; }
NAME="$TAP/$(basename "$FILE" .rb)"
export HOMEBREW_NO_AUTO_UPDATE=1 HOMEBREW_NO_INSTALL_CLEANUP=1 HOMEBREW_NO_ENV_HINTS=1
echo "== Ruby syntax"; ruby -c "$FILE"
echo "== brew style"; brew style --formula "$NAME"
echo "== brew audit (online)"; brew audit --formula --strict --online "$NAME"
echo "== Download and checksum"; brew fetch --formula --build-from-source "$NAME"
[ "$INSTALL" = 1 ] || { echo "Validated $NAME (installation not tested)."; exit 0; }
echo "== Install and test"; brew install --formula "$NAME"; brew test "$NAME"
echo "== Reinstall"; brew reinstall --formula "$NAME"
echo "== Uninstall"; brew uninstall --formula "$NAME"
echo "Validated $NAME including installation."
