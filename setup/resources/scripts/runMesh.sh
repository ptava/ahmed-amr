#!/usr/bin/bash
set -euo pipefail

. "$WM_PROJECT_DIR/bin/tools/RunFunctions" 

grid="coarse"

caseDir="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"

# Prepare case folders
bash "${caseDir}/resources/scripts/prepare.sh" ${grid}

# Get surface features
runApplication surfaceFeatures

# Create background mesh
runApplication blockMesh

# Create grid
runApplication decomposePar -force
runParallel snappyHexMesh
runParallel renumberMesh -overwrite -constant
runParallel checkMesh -allTopology -allGeometry

# Restore boudary conditions
ls -d processor* | xargs -i rm -rf ./{}/0
ls -d processor* | xargs -i cp -r 0.orig ./{}/0
