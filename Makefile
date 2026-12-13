.PHONY: all clean run dist


###########################################################
# Host operating system detection
###########################################################
ifeq ($(OS),Windows_NT)
  HOST := windows
else
  HOST := $(shell uname -s | tr '[:upper:]' '[:lower:]')
endif


###########################################################
# Automatic job parallelism (e.g. compilation)
###########################################################
ifeq ($(HOST),linux)
  JOBS := $(shell nproc)
else ifeq ($(HOST),darwin)
  JOBS := $(shell sysctl -n hw.logicalcpu)
else ifeq ($(HOST),windows)
  JOBS := $(NUMBER_OF_PROCESSORS)
endif

# (NOTE: if -j is provided without an argument, make tries building EVERYTHING all at once)
ifneq ($(strip $(JOBS)),)
  MAKEFLAGS += -j $(JOBS)
endif


###########################################################
# Default recipe
###########################################################
default: all


###########################################################
# Special recipes (e.g. 'make sdl2 release PLAT=windows')
###########################################################
ifneq (,$(findstring sdl2,$(MAKECMDGOALS)))
  BUILD_SDL2 := 1
endif

ifneq (,$(findstring sdl3,$(MAKECMDGOALS)))
  BUILD_SDL3 := 1
endif

ifneq (,$(findstring terminal,$(MAKECMDGOALS)))
  BUILD_TERMINAL := 1
endif

ifneq (,$(findstring release,$(MAKECMDGOALS)))
  RELEASE := 1
endif

sdl2: all
sdl3: all
terminal: all
release: all


###########################################################
# Actual platform makefile inclusion
###########################################################
# If target platform isn't specified, default to current OS
ifndef $(PLAT)
  PLAT := $(HOST)
endif

ifeq ($(PLAT),web)
  include misc/makefiles/web.mk
else ifeq ($(PLAT),weblegacy)
  include misc/makefiles/weblegacy.mk

else ifeq ($(PLAT),windows)
  include misc/makefiles/windows.mk
else ifeq ($(PLAT),darwin)
  include misc/makefiles/macos.mk
else ifeq ($(PLAT),linux)
  include misc/makefiles/linux.mk

else ifeq ($(PLAT),sunos)
  include misc/makefiles/solaris.mk
else ifeq ($(PLAT),hp-ux)
  include misc/makefiles/hpux.mk
else ifeq ($(PLAT),freebsd)
  include misc/makefiles/freebsd.mk
else ifeq ($(PLAT),openbsd)
  include misc/makefiles/openbsd.mk
else ifeq ($(PLAT),netbsd)
  include misc/makefiles/netbsd.mk
else ifeq ($(PLAT),dragonfly)
  include misc/makefiles/flybsd.mk

else ifeq ($(PLAT),haiku)
  include misc/makefiles/haiku.mk
else ifeq ($(PLAT),beos)
  include misc/makefiles/beos.mk
else ifeq ($(PLAT),serenityos)
  include misc/makefiles/serenityos.mk 
else ifeq ($(PLAT),irix)
  include misc/makefiles/irix.mk   
else ifeq ($(PLAT),riscos)
  include misc/makefiles/riscos.mk   
else ifeq ($(PLAT),gnu)
  include misc/makefiles/gnuhurd.mk

# Mobile systems
else ifeq ($(PLAT),ios)
  include misc/ios/Makefile
else ifeq ($(PLAT),android)
  include misc/android/Makefile

# Embedded systems
else ifeq ($(PLAT),wince)
  include misc/makefiles/wince.mk
else ifeq ($(PLAT),rpi)
  include misc/makefiles/rpi.mk

# SEGA consoles
else ifeq ($(PLAT),32x)
  include misc/32x/Makefile
else ifeq ($(PLAT),saturn)
  include misc/saturn/Makefile
else ifeq ($(PLAT),dreamcast)
  include misc/dreamcast/Makefile

# Sony consoles
else ifeq ($(PLAT),psp)
  include misc/psp/Makefile
else ifeq ($(PLAT),vita)
  include misc/vita/Makefile
else ifeq ($(PLAT),ps1)
  include misc/ps1/Makefile
else ifeq ($(PLAT),ps2)
  include misc/ps2/Makefile
else ifeq ($(PLAT),ps3)
  include misc/ps3/Makefile
else ifeq ($(PLAT),ps4)
  include misc/ps4/Makefile

# Microsoft consoles
else ifeq ($(PLAT),xbox)
  include misc/xbox/Makefile
else ifeq ($(PLAT),xbox360)
  include misc/xbox360/Makefile

# Nintendo consoles
else ifeq ($(PLAT),n64)
  include misc/n64/Makefile
else ifeq ($(PLAT),gba)
  include misc/gba/Makefile
else ifeq ($(PLAT),ds)
  include misc/nds/Makefile
else ifeq ($(PLAT),3ds)
  include misc/3ds/Makefile
else ifeq ($(PLAT),gamecube)
  include misc/gc/Makefile
else ifeq ($(PLAT),wii)
  include misc/wii/Makefile
else ifeq ($(PLAT),wiiu)
  include misc/wiiu/Makefile
else ifeq ($(PLAT),switch)
  include misc/switch/Makefile

# Other systems
else ifeq ($(PLAT),os/2)
  include misc/makefiles/os2.mk
else ifeq ($(PLAT),dos)
  include misc/makefiles/msdos.mk
else ifeq ($(PLAT),macclassic_68k)
  include misc/makefiles/macclassic_68k.mk
else ifeq ($(PLAT),macclassic_ppc)
  include misc/makefiles/macclassic_ppc.mk
else ifeq ($(PLAT),amiga_gcc)
  include misc/amiga/Makefile_68k
else ifeq ($(PLAT),amiga)
  include misc/amiga/Makefile
else ifeq ($(PLAT),atari_st)
  include misc/atari_st/Makefile

# unsupported platform..
else
$(error Unknown platform '$(PLAT)')
endif

