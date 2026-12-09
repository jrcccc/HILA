# Platform specific makefile for macOS (Apple Silicon) with Homebrew
#
# Requires Homebrew: fftw, open-mpi.  hilapp: hilapp/get_hilapp.sh, or build it with
# Homebrew llvm (make -C hilapp install).
#
# this is included from main.mk -file, which is in turn included from
# application makefile
#

# Define compiler: openmpi wrapper
CC := mpicxx
LD := mpicxx

# Define compilation flags
CPPSTD := c++17
CXXFLAGS_NOOPT := -x c++ --std=$(CPPSTD) -fno-rtti -Wno-nullability-completeness
ifndef DEBUG
	CXXFLAGS := $(CXXFLAGS_NOOPT) -O3 -mcpu=native
else
	CXXFLAGS := -g $(CXXFLAGS_NOOPT)
endif

# hilapp finds the macOS SDK (xcrun --show-sdk-path, or $SDKROOT) and its clang builtin
# headers (hilapp/include) itself

# Homebrew fftw and openmpi
BREW_PREFIX := $(shell brew --prefix)
BREW_INCLUDE := -I$(BREW_PREFIX)/include -I$(shell brew --prefix open-mpi)/include


LDLIBS  := -lfftw3 -lfftw3f -lm
LDFLAGS := -L$(BREW_PREFIX)/lib

# These variables must be defined here
#
HILAPP_OPTS := $(BREW_INCLUDE)
HILA_OPTS := -DDARWIN -I$(BREW_PREFIX)/include
