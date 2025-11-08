# Building macOS and iPad (iOS) Clients

This project relies on Godot 4.4.1 .NET. The export presets for macOS and iOS reuse the same metadata and icons as the existing Windows and Android builds.

## Prerequisites

- Godot **4.4.1 .NET** installed locally.
- Godot export templates for 4.4.1 installed (Godot prompts for this the first time you export).
- For iOS builds you must use a macOS machine with Xcode and an Apple Developer account to codesign the project.

## Installing the Godot CLI

Run [`scripts/install_godot.sh`](../scripts/install_godot.sh) to download the matching Godot 4.4.1 .NET headless binary into `tools/`.
The script caches the archive so subsequent executions are instant and creates a `tools/godot4` symlink that the export helper
locates automatically.

```bash
# Downloads the default Godot 4.4.1 .NET build for Linux into tools/
./scripts/install_godot.sh

# Override the version or flavour if you need a different build
GODOT_VERSION=4.4.1-stable GODOT_FLAVOR=mono ./scripts/install_godot.sh
```

Set the `GODOT_BIN` environment variable if you have an existing installation that you would rather reuse.

## Command line exports

The [`scripts/export.sh`](../scripts/export.sh) helper wraps the Godot command line exporter:

```bash
./scripts/export.sh macos  # Produces Build/mac/TheCrimsonScales_0.4.1.zip
./scripts/export.sh ios    # Produces Build/ios/TheCrimsonScales_0.4.1.xcodeproj.zip
```

If `tools/godot4` exists it is used automatically; otherwise the script falls back to `godot4` in your `PATH`. Override `GODOT_BIN`
if you need to point at a different executable.

## macOS packaging

The macOS export generates a `.app` bundle zipped at `Build/mac/TheCrimsonScales_0.4.1.zip`. The bundle is unsigned by default so you can sign it with your own Developer ID certificate if you plan to distribute it outside of itch.io.

## iPad (iOS) packaging

The iOS export preset is configured for the "Xcode project" method. After running the export:

1. Unzip `Build/ios/TheCrimsonScales_0.4.1.xcodeproj.zip` on a macOS machine.
2. Open the contained Xcode project.
3. Update the Team, provisioning profile, and bundle identifier if required.
4. Build and archive the project from Xcode to produce an `.ipa` for distribution or sideloading.

Godot cannot produce a signed `.ipa` without Xcode. The export preset leaves codesigning fields empty so you can provide your own values.
