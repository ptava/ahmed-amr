#!/usr/bin/bash
set -euo pipefail

gridType="${1:-coarse}"
nProc="${2:-16}"

caseDir="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
. "$caseDir/resources/scripts/helpers/UtilFunctions"

mkdir -p "$caseDir/constant" "$caseDir/system"

# Copy resources into the working case (overwriting any previous copies)
rsync -a --delete "$caseDir/resources/constant/" "$caseDir/constant/"
rsync -a --delete "$caseDir/resources/system/"   "$caseDir/system/"

# Function objects live in system/ by convention here
mkdir -p "$caseDir/system/functionObjects"
rsync -a --delete "$caseDir/resources/functionObjects/" "$caseDir/system/functionObjects/"

# Add sorted function objects to functions dictionary file
set_fos "$caseDir/system/functionObjects" "$caseDir/system/functions" || {
    echo "Failed to set function objects in functions dictionary."
    exit 1
}

# Set user defined number of processors in decomposeParDict
set_parallel "$caseDir/system/decomposeParDict" "$nProc" || {
    echo "Failed to set number of processors in decomposeParDict."
    exit 1
}

# Adjust blockMeshDict based on user-defined grid type
case "$gridType" in
    "coarse")
        cells="10 4 4"
        ;;
    "medium")
        cells="15 6 6"
        ;;
    "fine")
        cells="20 8 8"
        ;;
    "extraFine")
        cells="30 12 12"
        ;;
    *)
        echo "Unknown grid type: $gridType."
        echo "Valid options are: coarse, medium, fine."
        exit 1
        ;;
esac

foamDictionary "$caseDir/system/blockMeshDict" -entry "blocks" \
    -set "( hex (0 1 2 3 4 5 6 7) ($cells) simpleGrading (1 1 1) )" \
    > /dev/null 2>&1 && echo "Updated background grid with ($cells) cells"
