#!/usr/bin/env bash
set -euo pipefail

readonly MANIFEST_URL="https://github.com/Project-PenguinOS/manifest.git"
readonly MANIFEST_BRANCH="celerity"
readonly RAW_BASE="https://raw.githubusercontent.com/AOSPA-ON-CMF-PHONE-1/android_manifest/calcite"

if ! command -v repo >/dev/null 2>&1; then
    echo "error: repo command is not installed or is not in PATH" >&2
    exit 1
fi

if [ ! -d .repo ]; then
    repo init -u "$MANIFEST_URL" -b "$MANIFEST_BRANCH"
fi

mkdir -p .repo/local_manifests
curl -fL "$RAW_BASE/local_manifests/Tetris.xml" \
    -o .repo/local_manifests/Tetris.xml

repo sync -c --force-sync --no-clone-bundle --no-tags -j"${JOBS:-$(nproc)}"

# repo sync creates rom-build.sh as a symlink to vendor/aospa/build.sh.
# Keep a fallback only if the link is missing for some reason.
if [ ! -e rom-build.sh ]; then
    curl -fL "$RAW_BASE/rom-build.sh" -o rom-build.sh
fi
chmod +x rom-build.sh

echo
echo "Setup complete. Build with:"
echo "  ./rom-build.sh Tetris --gms -j\$(nproc)"
