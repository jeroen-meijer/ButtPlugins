# ButtPlugins

Plugins for macOS, built with [JUCE](https://juce.com). Cosmic Chords supports CLAP for Bitwig Studio and Audio Unit MIDI FX for Logic Pro. Buttcrusher is an Audio Unit effect.

| Plugin | What it does |
| --- | --- |
| [Cosmic Chords](CosmicChords/README.md) | MIDI chord generator. Audition chords in your key, build a progression, pick from 220 library progressions, play them as chords, rhythms or arpeggios, and drag the result into your DAW as MIDI. |
| [Buttcrusher](Buttcrusher/README.md) | Lo-fi bitcrusher effect. |

The [upstream website](https://cosmicchords.vercel.app) provides the Audio Unit download. Build the CLAP version from this fork using the instructions below. Website source is in [`website/`](website/).

## Build

Requirements: macOS, Xcode with command line tools, CMake 3.22 or later. JUCE, Catch2 and the CLAP JUCE extensions are fetched automatically by CMake.

```bash
cd CosmicChords
./build_mac.sh
```

The script builds a universal (Apple Silicon + Intel) CLAP plugin, installs it in `~/Library/Audio/Plug-Ins/CLAP` and applies an ad-hoc signature. Use `./build_mac.sh AU` to build and validate the Audio Unit for Logic instead. With Xcode 27, pass `-DCMAKE_OSX_DEPLOYMENT_TARGET=12.0` after the format argument. See [Cosmic Chords](CosmicChords/README.md) for Bitwig setup and tests.

## Licence

GNU Affero General Public License v3.0, the same open-source licence JUCE is offered
under. See [LICENSE](LICENSE).
