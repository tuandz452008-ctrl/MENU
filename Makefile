ARCHS = arm64
TARGET = iphone:clang:latest:15.0

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = TQTMenu

TQTMenu_FILES = TQTMenu.mm
TQTMenu_FRAMEWORKS = UIKit Foundation
TQTMenu_CFLAGS = -fobjc-arc

include $(THEOS_MAKE_PATH)/tweak.mk
