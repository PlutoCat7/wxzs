export THEOS_PACKAGE_SCHEME = roothide
TARGET := iphone:clang:16.5:14.0
ARCHS = arm64 arm64e
INSTALL_TARGET_PROCESSES = WeChat

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = WXZS
WXZS_FILES = Tweak.x src/WXConfig.m src/WXSettingsController.m
WXZS_CFLAGS = -fobjc-arc -Wno-deprecated-declarations -Wno-unused-variable
WXZS_FRAMEWORKS = UIKit Foundation

include $(THEOS_MAKE_PATH)/tweak.mk
