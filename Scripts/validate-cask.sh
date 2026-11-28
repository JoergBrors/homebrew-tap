#!/usr/bin/env bash
# Validates one cask of this tap.
#
# Usage: validate-cask.sh [--install] <tap-name> <cask-file>
#   <tap-name>   name under which this checkout is tapped, e.g. owner/tap
#   --install    additionally install, verify, reinstall and uninstall the cask into a temporary
#                application directory. Use only on a disposable machine: uninstalling may quit a running
#                copy of the application.
set -euo pipefail
INSTALL=0
if [ "${1:-}" = "--install" ]; then INSTALL=1; shift; fi
[ $# = 2 ] || { echo "usage: $0 [--install] <tap-name> <cask-file>" >&2; exit 2; }
TAP="$1"
FILE="$2"
[ -f "$FILE" ] || { echo "no such cask file: $FILE" >&2; exit 2; }
TOKEN="$(basename "$FILE" .rb)"
[[ "$TOKEN" =~ ^[a-z0-9][a-z0-9@.+-]*$ ]] || { echo "invalid cask token: $TOKEN" >&2; exit 1; }
NAME="$TAP/$TOKEN"
step() { echo "== $*"; }
fail() { echo "error: $*" >&2; exit 1; }
export HOMEBREW_NO_AUTO_UPDATE=1 HOMEBREW_NO_INSTALL_CLEANUP=1 HOMEBREW_NO_ENV_HINTS=1

step "Ruby syntax"
ruby -c "$FILE"
step "Static rules"
grep -qE "^cask \"$TOKEN\" do" "$FILE" || fail "the cask token must match the file name"
if grep -qE 'sha256[[:space:]]+:no_check' "$FILE" && ! grep -qE 'version[[:space:]]+:latest' "$FILE"; then
  fail "sha256 :no_check is not allowed for versioned casks"
fi
if grep -qE '^[[:space:]]*(preflight|postflight)[[:space:]]+do' "$FILE"; then
  fail "preflight/postflight blocks are not accepted in this tap"
fi
step "brew style"
brew style --cask "$NAME"
step "brew audit (online)"
brew audit --cask --strict --online "$NAME"
step "Download and checksum"
brew fetch --cask --force "$NAME"

[ "$INSTALL" = 1 ] || { echo "Validated $NAME (installation not tested)."; exit 0; }

APPDIR="$(mktemp -d)/Applications"
mkdir -p "$APPDIR"
cleanup() { brew list --cask "$TOKEN" >/dev/null 2>&1 && brew uninstall --cask "$NAME" >/dev/null 2>&1 || true; }
trap cleanup EXIT
if brew list --cask "$TOKEN" >/dev/null 2>&1; then trap - EXIT; fail "$TOKEN is already installed; refusing to touch it"; fi

step "Install into $APPDIR"
brew install --cask --appdir="$APPDIR" "$NAME"
APPS=()
while IFS= read -r -d '' app; do APPS+=("$app"); done < <(find "$APPDIR" -maxdepth 1 -name '*.app' -print0)

verify_apps() {
  local app exe archs
  for app in ${APPS[@]+"${APPS[@]}"}; do
    step "Signature, notarization and architecture of $(basename "$app")"
    codesign --verify --deep --strict --verbose=2 "$app"
    spctl --assess --type execute --verbose=4 "$app"
    exe="$(/usr/libexec/PlistBuddy -c 'Print :CFBundleExecutable' "$app/Contents/Info.plist")"
    archs="$(lipo -archs "$app/Contents/MacOS/$exe")"
    echo "architectures: $archs"
    case " $archs " in *" $(uname -m) "*) ;; *) fail "no $(uname -m) code in $app" ;; esac
    echo "minimum macOS: $(/usr/libexec/PlistBuddy -c 'Print :LSMinimumSystemVersion' "$app/Contents/Info.plist")"
  done
}
verify_apps

step "Reinstall (upgrade path)"
brew upgrade --cask --appdir="$APPDIR" "$NAME"
brew reinstall --cask --appdir="$APPDIR" "$NAME"
verify_apps

step "Uninstall"
brew uninstall --cask "$NAME"
for app in ${APPS[@]+"${APPS[@]}"}; do [ ! -e "$app" ] || fail "$app is still present after uninstalling"; done
trap - EXIT
echo "Validated $NAME including installation."
