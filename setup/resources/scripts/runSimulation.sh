#!/usr/bin/bash
set -euo pipefail

. "$WM_PROJECT_DIR/bin/tools/RunFunctions" 

#runParallel potentialFoam -initialiseUBCs
#runParallel applyBoundaryLayer -ybl 0.01
runParallel foamRun
