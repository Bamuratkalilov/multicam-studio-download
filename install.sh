#!/bin/bash
# Multicam Studio installer for Mac: downloads the latest version and puts it in Applications.
set -euo pipefail
REPO="Bamuratkalilov/multicam-studio-download"
DEST="${INSTALL_DIR:-/Applications}"
APP="Multicam Studio.app"

echo "→ Finding the latest Multicam Studio…"
URL=$(curl -fsSL "https://api.github.com/repos/$REPO/releases/latest" | grep -o '"browser_download_url": *"[^"]*mac-x64\.dmg"' | head -1 | sed 's/.*"\(https[^"]*\)"/\1/')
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
sleep 1
rm -rf "$DEST/$APP"
ditto "$MNT/$APP" "$DEST/$APP"
xattr -dr com.apple.quarantine "$DEST/$APP" 2>/dev/null || true

echo "✓ Multicam Studio is installed."
[ -z "${INSTALL_DIR:-}" ] && open "$DEST/$APP"
exit 0
