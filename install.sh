#!/bin/bash
# Installs Polaris from its release download: the built app only, never the source. Polaris has a 3-day free trial,
# started from the app, then needs a license key (Settings › License).
#
#   curl -fsSL https://raw.githubusercontent.com/xhakyu/polaris/main/install.sh | bash
#
# POLARIS_DMG_URL and POLARIS_INSTALL_DIR override the download and the install folder (for testing).
set -euo pipefail

VERSION="1.26.1"
# The public, binary-only release repo. Each release: run scripts/make-dmg.sh, attach the DMG to a release tagged
# v<version> there, and update VERSION and SHA256 here and in that repo's copy of this script.
DMG_URL="${POLARIS_DMG_URL:-https://github.com/xhakyu/polaris/releases/download/v$VERSION/Polaris-$VERSION.dmg}"
SHA256="99597c03eab0a3f3de278e5dd92f260a32e010bd9d3ac28fc7f34e4b06eb7e7a"  # from scripts/make-dmg.sh
APP_DIR="${POLARIS_INSTALL_DIR:-/Applications}"

say() { printf '\033[1m==>\033[0m %s\n' "$1"; }
fail() { printf '\033[31mPolaris was not installed:\033[0m %s\n' "$1" >&2; exit 1; }

[[ "$(uname -s)" == Darwin ]] || fail "Polaris runs on macOS only."
[[ "$(uname -m)" == arm64 ]] || fail "Polaris needs a Mac with Apple silicon."
(( $(sw_vers -productVersion | cut -d. -f1) >= 14 )) || fail "Polaris needs macOS 14 or later."

work=$(mktemp -d)
mount="$work/volume"
cleanup() { hdiutil detach "$mount" -quiet 2>/dev/null || true; rm -rf "$work"; }
trap cleanup EXIT

say "Downloading Polaris $VERSION"
curl -fL --progress-bar -o "$work/Polaris.dmg" "$DMG_URL" || fail "the download failed ($DMG_URL)."
echo "$SHA256  $work/Polaris.dmg" | shasum -a 256 -c --status \
    || fail "the download doesn't match Polaris $VERSION's checksum, so it may have been changed."

mkdir -p "$mount"
# hdiutil's deprecation notice is noise here; its errors are shown if the image won't open.
hdiutil attach -nobrowse -readonly -noautoopen -mountpoint "$mount" "$work/Polaris.dmg" >/dev/null 2>"$work/attach.log" \
    || { cat "$work/attach.log" >&2; fail "the disk image couldn't be opened."; }
[[ -d "$mount/Polaris.app" ]] || fail "the disk image has no Polaris.app."
codesign --verify --deep --strict -R '=identifier "com.polaris.Polaris" and certificate leaf = H"d5818111e78a046282754a0201fa8a524553e04c"' "$mount/Polaris.app" \
    || fail "Polaris.app did not pass signature verification."

say "Installing in $APP_DIR"
target="$APP_DIR/Polaris.app"
if [[ -d "$target" ]]; then  # replacing an older copy: quit it first
    osascript -e 'on run argv' -e 'tell application (item 1 of argv) to quit' -e 'end run' "$target" >/dev/null 2>&1 || true
    sleep 2
fi
sudo=""
[[ -w "$APP_DIR" ]] || { sudo="sudo"; echo "Your password is needed to write to $APP_DIR."; }
$sudo rm -rf "$target"
$sudo ditto "$mount/Polaris.app" "$target"

say "Opening Polaris"
open "$target"
echo "Polaris $VERSION is installed. Start the 3-day free trial when you're ready, or enter your license key in Settings › License."
