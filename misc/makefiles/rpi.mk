SOURCE_DIRS := src third_party/bearssl
BUILD_DIR	:= build/rpi
TARGET 		:= ClassiCube
DIST_NAME	:= ClassiCube

CFLAGS	:= -fvisibility=hidden -fno-ident -DCC_BUILD_RPI
LDFLAGS	:= -rdynamic
LIBS 	:= -lpthread -lX11 -lXi -lEGL -lGLESv2 -ldl
include misc/makefiles/common_config.mk

all: $(TARGET)$(OEXT)


#---------------------------------------------------------------------------------
# executable generation
#---------------------------------------------------------------------------------
include misc/makefiles/common_build.mk


#---------------------------------------------------------------------------------
# common targets
#---------------------------------------------------------------------------------
include misc/makefiles/common_targets.mk

dist: $(TARGET)
	$(call DIST_PKG_INIT_DEFAULT,$(TARGET))
	$(call DIST_PKG_ADD,misc/linux/install-desktop-entry.sh,install-desktop-entry.sh)
	$(call DIST_PKG_BUILD_TAR,$(TARGET))
