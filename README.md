# Navi6

- Customizable tabs
- Offline mode
- Beautiful interface
- Karaoke lyrics word-by-word
- Queue
- iPad / iPad mini layout
- English and Indonesian (Bahasa Indonesia) interface
- UwU

A native **Navidrome / Subsonic** client for **iOS 6**, written in Objective-C with a skeuomorphic interface.

## Requirements
- iOS 6.0 or newer (iPhone, iPad and iPad mini; armv7), a Navidrome (or other Subsonic API 1.16) server.
- A jailbroken device to install the `.deb` package.

## Installing
Download the latest `.deb` and install it with Cydia/Sileo, or over SSH:

```
dpkg -i uwu.boykisserdev.navi6_1.4_iphoneos-arm.deb && uicache
```

## Building (Theos, Linux/macOS)
1. Install [Theos](https://theos.dev) and put an `iPhoneOS6.1.sdk` in `$THEOS/sdks`.
2. `make package` -> `.deb` in `packages/`.
3. `make package install THEOS_DEVICE_IP=<device ip>` to install over SSH (jailbroken device).

The `.deb` is compressed with gzip so the old dpkg on iOS 6 can read it.

## Languages
The interface follows the device language. Currently available: English (default) and Indonesian.

To add a language, copy `Resources/id.lproj/Localizable.strings` to `Resources/<lang>.lproj/`, translate the values (keep the keys and the `%d` / `%@` placeholders), and add the language code to `CFBundleLocalizations` in `Resources/Info.plist`.

## Layout
- `Sources/`   Objective-C sources, headers, prefix header
- `Resources/` Info.plist, icons, launch images, `*.lproj` translations
- `Makefile`, `control`  Theos build and Debian package metadata

## Changelog
### 1.4
- Theos build (build on Linux/macOS without Xcode), repository reorganized into `Sources/` and `Resources/`
- Indonesian translation and localization support for all user-facing strings
- Fix layout on iPad / iPad mini (runs natively instead of in iPhone compatibility mode)

### 1.3
- Original release by boykisserdev

## Credits
Navi6 was created by [boykisserdev](https://github.com/boykisserdev/Navi6). This fork adds the Theos build, Indonesian localization and iPad support. See `LICENSE` for the license.
