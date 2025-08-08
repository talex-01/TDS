#!/bin/bash

# Define the number of times to execute each program
NTIMES=10

# Define the number of seconds to wait for CPU cooldown
COOLDOWN_SECONDS=30

# Define power limit values
POWER_LIMITS=(6)

# Define the GHC versions you want to test
# GHC_VERSIONS=("7.10.3" "8.0.2" "8.8.4" "9.6.4" "9.12.2" "nightly")
GHC_VERSIONS=( "8.8.4" "9.6.4" "9.12.2")

# -----------------------------------------------------------------------------
# 1) Compile sensors which will be used to calculate cool temperature
# -----------------------------------------------------------------------------
cd RAPL
gcc -shared -o sensors.so sensors.c
cd ..

# -----------------------------------------------------------------------------
# 2) Update the temperature value
# -----------------------------------------------------------------------------
cd Utils/
python3 temperatureUpdate.py "$COOLDOWN_SECONDS"


# -----------------------------------------------------------------------------
# 3) Update Makefiles to run each program NTIMES times (only in Languages/Haskell)
# -----------------------------------------------------------------------------
for program in "../Languages/Haskell"/*; do
    if [ -d "$program" ]; then
        makefile_path="$program/Makefile"
        if [ -f "$makefile_path" ]; then
            python3 ntimesUpdate.py "$NTIMES" "$makefile_path"
        else
            echo "Makefile not found: $makefile_path"
        fi
    fi
done
cd ..

# -----------------------------------------------------------------------------
# 4) Main loop: GHC versions, RAPL power limits, then measure and measure_O2
# -----------------------------------------------------------------------------
for ghc_ver in "${GHC_VERSIONS[@]}"; do
    echo ""
    echo "=========================================="
    echo "Testing GHC version $ghc_ver"
    echo "=========================================="

    # Adjust to your method of switching GHC versions:
    # ghcup set ghc "$ghc_ver"
    # or PATH changes, update-alternatives, etc.

    # Loop over each power limit
    for limit in "${POWER_LIMITS[@]}"; do
        echo ""
        echo "[GHC=$ghc_ver] Applying RAPL power limit: $limit W"

        # Update RAPL cap
        cd Utils/
        python3 raplCapUpdate.py "$limit" ../RAPL/main.c
        cd ..

        # Rebuild the RAPL tool
        cd RAPL/
        rm sensors.so
        make
        cd ..

        # Iterate only over Haskell directories ("algorithms")
        for program in "Languages/Haskell"/*; do
            if [ -d "$program" ]; then
                # Extract just the last part (algorithm name)
                algorithmName="$(basename "$program")"

                # Prepare the results directory for this GHC version + algorithm
                resultsFolder="Results/$ghc_ver/$algorithmName"
                mkdir -p "$resultsFolder"

                makefile_path="$program/Makefile"
                if [ -f "$makefile_path" ]; then
                    cd "$program" || exit

                    # 1) Run 'measure'
                    make compile
                    make measure

                    if [ -f measurements.csv ]; then
                        mv -f measurements.csv  "../../../$resultsFolder/measure.csv"
                    else
                        echo "No measurements.csv produced (measure) for $algorithmName"
                    fi

                    # 2) Run 'measure_O2'
                    make compile
                    make measure_O2

                    if [ -f measurements.csv ]; then
                        mv -f measurements.csv "../../../$resultsFolder/measure_O2.csv"
                    else
                        echo "No measurements.csv produced (measure_O2) for $algorithmName"
                    fi

                    make clean
                    cd ../../..
                else
                    echo "Makefile not found: $makefile_path"
                fi
            fi
        done
    done
done

# -----------------------------------------------------------------------------
# 5) Clean up RAPL directory
# -----------------------------------------------------------------------------
cd RAPL/
make clean
cd ..

# -----------------------------------------------------------------------------
# 6) Optional: Reboot system
# -----------------------------------------------------------------------------
# sudo reboot
