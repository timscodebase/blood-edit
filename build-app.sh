#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

BLOOD="${BLOOD:-blood}"
if ! command -v "$BLOOD" >/dev/null 2>&1; then
    if [[ -x "$HOME/.blood/toolchains/v0.0.22/blood" ]]; then
        BLOOD="$HOME/.blood/toolchains/v0.0.22/blood"
    else
        echo "error: blood compiler not found on PATH or at ~/.blood/toolchains/v0.0.22/blood" >&2
        exit 1
    fi
fi

echo "==> Checking package"
"$BLOOD" check

echo "==> Running tests"
"$BLOOD" test

echo "==> Building native binary"
"$BLOOD" build blood_edit.main -o blood-edit

echo "==> Assembling BloodEdit.app"
rm -rf BloodEdit.app
mkdir -p BloodEdit.app/Contents/MacOS BloodEdit.app/Contents/Resources
cp blood-edit BloodEdit.app/Contents/MacOS/blood-edit
chmod +x BloodEdit.app/Contents/MacOS/blood-edit
cp assets/Info.plist BloodEdit.app/Contents/Info.plist

echo "ok: built BloodEdit.app"
