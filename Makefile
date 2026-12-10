# Navi6 - Navidrome/Subsonic client for iOS 6
# Build:  make package        (produces packages/uwu.boykisserdev.navi6_1.3_iphoneos-arm.deb)
# Needs an iOS 6.x SDK in $THEOS/sdks (e.g. iPhoneOS6.1.sdk).

# Old iOS devices ship a dpkg that cannot read xz/zstd debs
THEOS_PLATFORM_DEB_COMPRESSION_TYPE = gzip

ARCHS = armv7
TARGET = iphone:clang:6.1:6.0

include $(THEOS)/makefiles/common.mk

APPLICATION_NAME = Navi6

Navi6_FILES = $(wildcard Sources/*.m)
Navi6_FRAMEWORKS = UIKit Foundation CoreGraphics QuartzCore AVFoundation MediaPlayer CoreMedia Security SystemConfiguration
Navi6_CFLAGS = -fobjc-arc -DNS_BLOCK_ASSERTIONS=1 -include Sources/Navi6-Prefix.pch -ISources

include $(THEOS_MAKE_PATH)/application.mk
