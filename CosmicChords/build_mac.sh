#!/bin/bash
# Usage: ./build_mac.sh [CLAP|AU]
set -e
cd "$(dirname "$0")"

format="${1:-CLAP}"
case "$format" in
    CLAP|AU) ;;
    *) echo "Usage: $0 [CLAP|AU]"; exit 1 ;;
esac
if [ "$#" -gt 0 ]; then shift; fi

if ! command -v cmake >/dev/null 2>&1; then
    echo "CMake is not installed."
    echo "Install it with Homebrew:   brew install cmake"
    echo "or download it from:        https://cmake.org/download/"
    exit 1
fi

echo "==> Configuring (downloads JUCE the first time, takes a minute)..."
cmake -B build-mac -G Xcode "$@"

echo "==> Building $format..."
cmake --build build-mac --config Release --target "CosmicChords_$format"

if [ "$format" = CLAP ]; then
    plugin="${HOME}/Library/Audio/Plug-Ins/CLAP/CosmicChords.clap"
    codesign --force --sign - "$plugin"
    codesign --verify --strict "$plugin"
    echo "Done! Installed to $plugin"
    echo "In Bitwig, add Cosmic Chords before an instrument on the same track."
    exit 0
fi

echo "==> Refreshing the macOS plug-in cache..."
killall -9 AudioComponentRegistrar 2>/dev/null || true

echo "==> Validating with Apple's auval..."
if auval -v aumi Cosc Mypl >/tmp/cosmicchords_auval.log 2>&1; then
    echo "    auval: PASSED"
else
    echo "    auval reported a problem. See /tmp/cosmicchords_auval.log"
    exit 1
fi

echo ""
echo "Done! Installed to ~/Library/Audio/Plug-Ins/Components/CosmicChords.component"
echo "Open Logic Pro -> MIDI FX slot -> Audio Units -> MyPlugins -> Cosmic Chords"
