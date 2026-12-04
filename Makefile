# Universal 32-bit build for early iOS devices.
# Xcode 16.4 is intentionally pinned in GitHub Actions because newer
# Xcode 27 toolchains remove ld-classic, which older iOS binaries need.
TARGET = iphone:clang:3.1.3:3.0
ARCHS = armv6 armv7
PACKAGE_FORMAT = ipa

include $(THEOS)/makefiles/common.mk

APPLICATION_NAME = Tap
Tap_FILES = Tap/main.m Tap/AppDelegate.m Tap/GameViewController.m
Tap_FRAMEWORKS = UIKit Foundation
Tap_CFLAGS = -fno-objc-arc
Tap_USE_MODULES = 0
Tap_INSTALL_PATH = /Applications
Tap_RESOURCE_FILES = Tap/Info.plist Tap/Icon.png

include $(THEOS_MAKE_PATH)/application.mk
