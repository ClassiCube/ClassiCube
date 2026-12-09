SOURCE_DIRS := src third_party/bearssl
BUILD_DIR	:= build/irix
TARGET 		:= ClassiCube

CFLAGS  := -fvisibility=hidden -fno-ident
LDFLAGS	:= -rdynamic
LIBS 	:= -lGL -lX11 -lXi -lpthread -ldl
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
