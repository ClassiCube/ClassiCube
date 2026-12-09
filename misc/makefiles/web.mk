SOURCE_DIRS := src src/webclient
BUILD_DIR	:= build/web
TARGET 		:= ClassiCube
OEXT    	:= .html

CFLAGS	:= -g
LDFLAGS	:= -g -s WASM=1 -s NO_EXIT_RUNTIME=1 -s ABORTING_MALLOC=0 -s ALLOW_MEMORY_GROWTH=1 -s TOTAL_STACK=256Kb
LIBS 	:= --js-library src/webclient/interop_web.js
include misc/makefiles/common_config.mk

all: $(TARGET)$(OEXT)


#---------------------------------------------------------------------------------
# executable generation
#---------------------------------------------------------------------------------
CC      := emcc
include misc/makefiles/common_build.mk


#---------------------------------------------------------------------------------
# common targets
#---------------------------------------------------------------------------------
include misc/makefiles/common_targets.mk
