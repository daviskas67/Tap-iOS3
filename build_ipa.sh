#!/bin/sh
set -eu

ROOT="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"
cd "$ROOT"

: "${THEOS:=$HOME/theos}"
export THEOS

if [ ! -d "$THEOS" ]; then
    echo "ERROR: Theos was not found at: $THEOS" >&2
    exit 1
fi
if [ ! -d "$THEOS/sdks/iPhoneOS3.1.3.sdk" ]; then
    echo "ERROR: Missing $THEOS/sdks/iPhoneOS3.1.3.sdk" >&2
    echo "Install the iPhoneOS 3.1.3 SDK before building." >&2
    exit 1
fi
if ! command -v zip >/dev/null 2>&1 || ! command -v unzip >/dev/null 2>&1; then
    echo "ERROR: zip and unzip are required." >&2
    exit 1
fi

make clean
make package FINALPACKAGE=1

IPA_FILE="$(find packages -maxdepth 1 -type f -name '*.ipa' -print | sort | tail -n 1)"
if [ -z "$IPA_FILE" ]; then
    echo "ERROR: Theos did not create an IPA package." >&2
    exit 1
fi

OUT="$ROOT/Tap.ipa"
cp "$IPA_FILE" "$OUT"
unzip -t "$OUT" >/dev/null

CHECK_DIR="$(mktemp -d)"
trap 'rm -rf "$CHECK_DIR"' EXIT
unzip -q "$OUT" -d "$CHECK_DIR"
APP="$CHECK_DIR/Payload/Tap.app"
BIN="$APP/Tap"
[ -d "$APP" ] || { echo "ERROR: Payload/Tap.app is missing." >&2; exit 1; }
[ -f "$BIN" ] || { echo "ERROR: Tap executable is missing." >&2; exit 1; }
[ -f "$APP/Info.plist" ] || { echo "ERROR: Info.plist is missing." >&2; exit 1; }

if command -v lipo >/dev/null 2>&1; then
    echo "Binary architectures:"
    lipo -info "$BIN"
    lipo -verify_arch armv6 armv7 "$BIN"
fi
if command -v plutil >/dev/null 2>&1; then
    MINIMUM_OS="$(plutil -extract MinimumOSVersion raw -o - "$APP/Info.plist")"
    echo "Minimum iOS version: $MINIMUM_OS"
    [ "$MINIMUM_OS" = "3.0" ] || { echo "ERROR: Expected MinimumOSVersion 3.0." >&2; exit 1; }
fi

echo "Created and validated: $OUT"
