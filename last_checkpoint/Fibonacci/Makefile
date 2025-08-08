# FibonacciRecursive Makefile

# Variables
NTIMES ?= 10
FIBONUMBER ?= 45
GHC ?= ghc

SRC = Fibonacci.hs
EXE = FibonacciRec_exe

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
	./$(EXE) $(FIBONUMBER)

measure: compile
	$(USE_SUDO) modprobe msr
	$(USE_SUDO) $(RAPL_MAIN) "./$(EXE) $(FIBONUMBER)" Haskell FibonacciRecursive $(NTIMES)

measure_O2: compile_O2
	$(USE_SUDO) modprobe msr
	$(USE_SUDO) $(RAPL_MAIN) "./$(EXE)_O2 $(FIBONUMBER)" Haskell FibonacciRecursive $(NTIMES)

clean:
	rm -f $(EXE) $(EXE)_O2 *.o *.hi
