# Navi6

- Customizable tabs
- Offline mode
- Beautiful interface
- Karaoke lyrics word-by-word
- Queue
- UwU

A native **Navidrome / Subsonic** client for **iOS 6**, written in Objective-C with a skeuomorphic interface.

## Requirements
- iOS 6.0 or newer (iPhone; iPad is experimental), a Navidrome (or other Subsonic API 1.16) server.

## Building (Theos, Linux/macOS)
1. Install [Theos](https://theos.dev) and put an `iPhoneOS6.1.sdk` in `$THEOS/sdks`.
2. `make package` -> `.deb` in `packages/`.
3. `make package install THEOS_DEVICE_IP=<device ip>` to install over SSH (jailbroken device).

## Layout
- `Sources/`   Objective-C sources, headers, prefix header
- `Resources/` Info.plist, icons, launch images
- `Makefile`, `control`  Theos build and Debian package metadata
