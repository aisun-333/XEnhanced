# XEnhanced

[日本語](README.md) | **English**

An unofficial UI enhancement project for the X client on iOS and iPadOS.

[![Version](https://img.shields.io/badge/version-1.0.0-blue)](../../releases)
[![License](https://img.shields.io/badge/license-GPL--3.0-blue)](LICENSE)

## Features

- Desktop-style iPad layout, fixed sidebar, and adjustable right-column width.
- Split-view post details, independently configurable from the desktop-style layout.
- In the native layout, the right column appears only when opening post details.
- Adjustable profile avatar size (48 pt by default), text size, theme, and accent color.
- Media saving, video player, post-to-image export, and link conversion.
- Compatibility measures to preserve the native multi-image display.
- Grok translation compatibility and a promoted-item display filter.
- Settings backup and restore.

## Compatibility

Developed for X 12.49.x on arm64 iOS/iPadOS devices. The project depends on internal host-app APIs, so compatibility with every version or device is not guaranteed. Translation and ad filtering require on-device validation.

## Known issues

- **Direct messages (DMs) cannot be opened.** In some environments, encryption key recovery fails even after entering the correct passcode, preventing access to DMs. This issue is unresolved in the current version. XEnhanced does not disable DM authentication or encryption.
- Grok translation and promoted-item filtering may behave differently depending on the host-app version and server-side configuration.

## Build

Requires macOS and Xcode. Open `XEnhanced.xcodeproj` and use the `XEnhanced` scheme with the Release configuration.

```sh
xcodebuild -project XEnhanced.xcodeproj \
  -scheme XEnhanced -configuration Release -sdk iphoneos \
  -derivedDataPath build CODE_SIGNING_ALLOWED=NO CODE_SIGNING_REQUIRED=NO
```

Output: `build/Build/Products/Release-iphoneos/XEnhanced.dylib`

CMake can also build the C++ portion. A CMake build on Linux does not generate the iOS dylib or validate the Objective-C/UIKit code.

Keep `WebXTID.js` with the source tree because it is a resource used by the existing WebLogin integration.

## Releases

Source code belongs in this repository; compiled dylibs are distributed as GitHub Release assets. Do not include the X application IPA, signing certificates, or personal authentication information.

Version 1.0.0 resets the version numbering of the previous development builds for public distribution. Rebuild for iOS and verify the result on a device before publishing the binary.

## License and credits

GPL-3.0. See [LICENSE](LICENSE) and [NOTICE.md](NOTICE.md).

This project uses and draws on parts of [NeoFreeBird](https://github.com/NeoFreeBird/app). It is not an official project of X Corp. or NeoFreeBird.
