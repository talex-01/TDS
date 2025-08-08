# MatrixMultiplication Makefile

# Variables
NTIMES ?= 10
GHC ?= ghc

SRC = MatrixMultiplication.hs
EXE = MatrixMultiplication_exe

GHC_VERSION := $(shell $(GHC) --numeric-version)
ifeq ($(GHC_VERSION),7.10.3)
    GHCFLAGS = -optl-no-pie
else
    GHCFLAGS =
endif

USE_SUDO ?= sudo
RAPL_MAIN ?= ../../../RAPL/main

.PHONY: compile compile_O2 run measure measure_O2 clean

compile:
	$(GHC) -O0 $(GHCFLAGS) $(SRC) -o $(EXE)

compile_O2:
	$(GHC) -O2 $(GHCFLAGS) $(SRC) -o $(EXE)_O2

run:
	./$(EXE)

measure: compile
	$(USE_SUDO) modprobe msr
	$(USE_SUDO) $(RAPL_MAIN) "./$(EXE)" Haskell MatrixMultiplication $(NTIMES)

measure_O2: compile_O2
	$(USE_SUDO) modprobe msr
	$(USE_SUDO) $(RAPL_MAIN) "./$(EXE)_O2" Haskell MatrixMultiplication $(NTIMES)

clean:
	rm -f $(EXE) $(EXE)_O2 *.o *.hi
