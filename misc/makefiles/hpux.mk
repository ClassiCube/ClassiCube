SOURCE_DIRS := src third_party/bearssl
BUILD_DIR	:= build/hpux
TARGET 		:= ClassiCube
DIST_NAME	:= ClassiCube

CFLAGS	:= -std=c99 -D_POSIX_C_SOURCE=200112L -D_XOPEN_SOURCE=600 -D_DEFAULT_SOURCE -D_BSD_SOURCE -fvisibility=hidden -fno-ident
LDFLAGS := -rdynamic
LIBS    := -lm -lX11 -lXi -lXext -L/opt/graphics/OpenGL/lib/hpux32 -lGL -lpthread
include misc/makefiles/common_config.mk

all: $(TARGET)$(OEXT)


#---------------------------------------------------------------------------------
# executable generation
#---------------------------------------------------------------------------------
CC := gcc
include misc/makefiles/common_build.mk


#---------------------------------------------------------------------------------
# common targets
#---------------------------------------------------------------------------------
include misc/makefiles/common_targets.mk

dist: $(TARGET)
	$(call DIST_PKG_INIT_DEFAULT,$(TARGET))
	$(call DIST_PKG_BUILD_TAR,$(TARGET))
