# The Crimson Scales
Digital implementation of The Crimson Scales, a fanmade expansion for Gloomhaven.

## Project Description
The Crimson Scales goes Digital!

As you might know, The Crimson Scales, created by Boardgame613, is the famous fan-made expansion for Gloomhaven. It had multiple printing runs, and has been enjoyed by a lot of gamers worldwide. There have been many requests for a third printing, but unfortunately that has not happened yet...

Available for Windows, macOS, Android, and iPad (iOS), you can play from the comfort of your computer or even on the go on your commute!

### Building desktop and mobile clients

Exports are configured in [`Game/export_presets.cfg`](Game/export_presets.cfg). Detailed steps are documented in [`docs/mac_ios_builds.md`](docs/mac_ios_builds.md). To build the macOS app bundle zip and the iPad (iOS) Xcode project archive from the command line:

1. Install Godot **4.4.1 .NET** along with the official export templates. `./scripts/install_godot.sh` downloads the matching
   Linux binary and makes it available as `tools/godot4` for automated builds.
2. Point the `GODOT_BIN` environment variable at the Godot binary you installed if it is not named `godot4` or if you are using
   a non-Linux platform.
3. Run `./scripts/export.sh macos` to create `Build/mac/TheCrimsonScales_0.4.1.zip`.
4. Run `./scripts/export.sh ios` to create `Build/ios/TheCrimsonScales_0.4.1.xcodeproj.zip`.

The macOS archive contains a signed-or-signable `.app` bundle. The iOS export contains an Xcode project that must be opened on a macOS machine for signing and packaging into an `.ipa` before submission to TestFlight or sideloading onto an iPad.

## Installation
Builds can be downloaded on [itch.io](https://bas-hoogeboom.itch.io/the-crimson-scales).

Download the source code through GIT or GitHub, and open the project in [Godot](https://godotengine.org/) 4.4.1 .NET with C# support.

## Contributing

Pull requests are welcome. For major changes, please open an issue first to discuss what you would like to change. Or let me know on Discord or Reddit.

## License
The Crimson Scales is designed and produced by fans. This is not an official product of [Cephalofair Games](https://cephalofair.com/). All Gloomhaven materials are owned by Cephalofair Games, and used under Creative Commons BY-NC-SA 4.0 license.
Gloomhaven® is a registered trademark of Cephalofair Games LLC.

The Crimson Scales was created by various creators. The creators whose contributions are currently in the game include but are not limited to:
- Boardgame613
- Alexandr Elichev
- Quasilocal
- TH3 DISC1PLE
- Themris
- Dareth

The Music and Sound Effects are the property of various artists, including but not limited to:
- thomas devlin
- Fictium Sound Design
- John Leonard French
- EminYILDIRIM
- Robinhood76

These pieces of Audio are licensed to be used for this product specifically, and cannot be used in other games or products.
They have been removed from the repo to make sure they're not misused. The game still works without them.

Included are the following plugins created by various authors, used under the MIT License:
- [GDTask](https://github.com/Fractural/GDTask)
- [GTweensGodot](https://github.com/Guillemsc/GTweensGodot)

Contributors:
- Sergey Burgsdorf
- NastoK

Most of the other Code and Godot asset files used in this project were made by Bas Hoogeboom. These are licensed as follows:
~~~~
MIT License

Copyright (c) 2025 Bas Hoogeboom

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
~~~~
### License TLDR:
You can fork or download the project and do your own thing. If you plan to distribute something you made using this project, you:
- MUST credit Cephalofair appropriately under its license. If you want to adapt official content, it is best to contact them regarding legal matters.
- CAN use the code and project files however the hell you want, any credits are much appreciated.