SOURCE_DIRS := src src/macclassic
BUILD_DIR 	:= build/mac
TARGET 		:= ClassiCube-ppc
BUILD_ARCH  := ppc

LIBS		:= -lm
OEXT    	:= .elf
# performance too slow if not in release mode
RELEASE		:= 1
include misc/makefiles/common_config.mk

all: $(TARGET).dsk


#------------------------------------------------
# Compiler tools
#------------------------------------------------
# path to RETRO68
RETRO68=../Retro68-build/toolchain

PREFIX=$(RETRO68)/powerpc-apple-macos
CC=$(RETRO68)/bin/powerpc-apple-macos-gcc
CXX=$(RETRO68)/bin/powerpc-apple-macos-g++
MakePEF=$(RETRO68)/bin/MakePEF

REZ=$(RETRO68)/bin/Rez
REZFLAGS=-I$(PREFIX)/RIncludes


#---------------------------------------------------------------------------------
# executable generation
#---------------------------------------------------------------------------------
include misc/makefiles/common_build.mk

$(TARGET).pef: $(TARGET).elf
	$(MakePEF) $(TARGET).elf -o $(TARGET).pef

$(TARGET).bin $(TARGET).APPL $(TARGET).dsk: $(TARGET).pef
	$(REZ) $(REZFLAGS) \
		"misc/macclassic/ppcAPPL.r" \
		-t "APPL" -c "????" \
		--data $(TARGET).pef \
		-o $(TARGET).bin --cc $(TARGET).APPL --cc $(TARGET).dsk


#---------------------------------------------------------------------------------
# common targets
#---------------------------------------------------------------------------------
include misc/makefiles/common_targets.mk
