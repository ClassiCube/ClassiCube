BUILD_DIR 	:= build/msdos
SOURCE_DIRS	:= src src/msdos
TARGET 		:= CCDOS

 # performance too slow if not in release mode
RELEASE		:= 1
include misc/makefiles/common_config.mk
OEXT		:= .EXE

all: $(TARGET)$(OEXT)


#---------------------------------------------------------------------------------
# executable generation
#---------------------------------------------------------------------------------
CC		:= i586-pc-msdosdjgpp-gcc
include misc/makefiles/common_build.mk


#---------------------------------------------------------------------------------
# common targets
#---------------------------------------------------------------------------------
include misc/makefiles/common_targets.mk
