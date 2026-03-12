### Motivation
Exploit ahmed body high fidelity simulations to validate SA-URANS+AMR approach. To this end, we will use validation case study available in hf/neasthon/ahmedml database to compare results obtained with SA-URANS+AMR against reference DDES results.

Starting grid will be the coarse grid used in the reference DDES simulations.

High-fidelity dataset relies on "fine" grid discretization.

coarse: 3.4M
medium: 9.7M
fine: 20.7M
extrafine: 33.8M

### Idea
Perform coarse grid simulation without AMR
Allocate additional resources for AMR to match resources available in the finest grid

### Comparison data
Available data on whole domain: force coefficients and flow fields

- coefficients over time and mean values
- mean flow fields for probes location with statistical metrics for comparison

## TODO
-[ ] prepare probes function object for mean quantities comparison (U, p)
-[ ] prepare setup for SA-URANS with AMR
-[ ] run SA-URANS without AMR on coarse grid
-[ ] run SA-URANS with AMR on coarse grid (examples of resources optimization)
