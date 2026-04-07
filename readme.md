### Motivation
Exploit ahmed body high fidelity simulations to validate SA-URANS+AMR approach. To this end, we will use validation case study available in hf/neasthon/ahmedml database to compare results obtained with SA-URANS+AMR against reference DDES results.

Starting grid will be the coarse grid used in the reference DDES simulations.

"High-fidelity" dataset relies on "fine" grid discretization.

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
- mean flow fields 

Dataset has been sampled to create a qualitative/quantitative between current simulations and reference dataset, with probes placed nearby the Ahmed body and in the wake region.

## TODO
-[ ] prepare probes function object for mean quantities comparison (`UMeanMag`, `pMean`, `vorticityMeanMag`)
-[ ] prepare setup for SA-URANS with AMR
-[ ] run SA-URANS without AMR on coarse grid
-[ ] run SA-URANS with AMR on coarse grid (examples of resources optimization)

>[!NOTE]
> maxCourant detected at 1.3 considering dataset setup and coarse grid
> "set.." type of function objects do not work with "collated" fileHandler
