# QuickSort Makefile

# Variables
NTIMES ?= 10
NUMBERS ?= 5 3 8 1 2 9 4 7 6
GHC ?= ghc

SRC = QuickSort.hs
EXE = QuickSort_exe

GHC_VERSION := $(shell $(GHC) --numeric-version)
ifeq ($(GHC_VERSION),7.10.3)
    GHCFLAGS = -optl-no-pie
else
    GHCFLAGS =
endif

# Use sudo by default; override with empty string in Docker.
USE_SUDO ?= sudo

# Define the RAPL tool location; override externally if needed.
RAPL_MAIN ?= ../../../RAPL/main

.PHONY: compile compile_O2 run measure measure_O2 clean

compile:
	$(GHC) -O0 $(GHCFLAGS) $(SRC) -o $(EXE)

compile_O2:
	$(GHC) -O2 $(GHCFLAGS) $(SRC) -o $(EXE)_O2

run:
	./$(EXE) $(NUMBERS)

measure: compile
	$(USE_SUDO) modprobe msr
	$(USE_SUDO) $(RAPL_MAIN) "./$(EXE) $(NUMBERS)" Haskell QuickSort $(NTIMES)

measure_O2: compile_O2
	$(USE_SUDO) modprobe msr
	$(USE_SUDO) $(RAPL_MAIN) "./$(EXE)_O2 $(NUMBERS)" Haskell QuickSort $(NTIMES)

clean:
	rm -f $(EXE) $(EXE)_O2 *.o *.hi
