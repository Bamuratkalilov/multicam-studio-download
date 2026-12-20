#!/bin/bash
# Multicam Studio installer for Mac: downloads the latest version and puts it in Applications.
set -euo pipefail
REPO="Bamuratkalilov/multicam-studio-download"
DEST="${INSTALL_DIR:-/Applications}"
APP="Multicam Studio.app"

# M1/M2/M3/M4 Macs get the Apple Silicon version, Intel Macs the Intel one.
ARCH=x64
if [ "$(uname -m)" = "arm64" ] || [ "$(sysctl -in hw.optional.arm64 2>/dev/null)" = "1" ]; then ARCH=arm64; fi
if [ "$ARCH" = arm64 ]; then echo "→ Finding the latest Multicam Studio (Apple M chip)…"; else echo "→ Finding the latest Multicam Studio (Intel)…"; fi
URL=$(curl -fsSL "https://api.github.com/repos/$REPO/releases/latest" | grep -o "\"browser_download_url\": *\"[^\"]*mac-$ARCH\.dmg\"" | head -1 | sed 's/.*"\(https[^"]*\)"/\1/')
[ -n "$URL" ] || { echo "Could not find the download. Please try again later."; exit 1; }

TMP=$(mktemp -d)
MNT=""
cleanup() { [ -n "$MNT" ] && hdiutil detach "$MNT" -quiet 2>/dev/null || true; rm -rf "$TMP"; }
trap cleanup EXIT

echo "→ Downloading (about 170 MB)…"
curl -fL --progress-bar -o "$TMP/mcs.dmg" "$URL"

echo "→ Installing into $DEST…"
MNT=$(hdiutil attach -nobrowse -readonly -mountrandom "$TMP" "$TMP/mcs.dmg" | tail -1 | awk -F'\t' '{print $NF}')
osascript -e 'tell application "Multicam Studio" to quit' >/dev/null 2>&1 || true
# wait until the old app and its studio server have really closed (max ~40 s)
for i in $(seq 1 80); do pgrep -f "$DEST/$APP/Contents/" >/dev/null || break; sleep 0.5; done
sleep 1
rm -rf "$DEST/$APP"
ditto "$MNT/$APP" "$DEST/$APP"
xattr -dr com.apple.quarantine "$DEST/$APP" 2>/dev/null || true

echo "✓ Multicam Studio is installed."
[ -z "${INSTALL_DIR:-}" ] && open "$DEST/$APP"
exit 0
