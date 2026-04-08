## Ahmed body validation case study for SA-URANS+AMR approach
### Motivation
Exploit ahmed body high fidelity simulations to validate SA-URANS+AMR approach. To this end, we will use validation case study available in hf/neasthon/ahmedml database to compare results obtained with SA-URANS+AMR against reference DDES results.

Starting grid will be the coarse grid used in the reference DDES simulations.

"High-fidelity" dataset relies on "fine" grid discretization.

Grid sensitivity analysis:
- coarse: 3.4M
- medium: 9.7M
- fine: 20.7M
- extrafine: 33.8M

### Idea
Perform coarse grid simulation without AMR
Allocate additional resources for AMR to match resources available in the finest grid

### Comparison data
Available data on whole domain: force coefficients and flow fields

- coefficients over time and mean values
- mean flow fields 

Sampling the dataset to create a qualitative/quantitative between current simulations and reference dataset, with probes placed nearby the Ahmed body and in the wake region.

#### Grid sensitivity analysis
After sampling of simulation results coming from grid sensitivity analysis, we have the following (with reference to `extrafine` grid results):
| Id             | NMSE-UMeanMag | MG-UMeanMag | GV-UMeanMag | 
|----------------|---------------|-------------|-------------|
| *coarse*       | 0.00021       | 1.00606     | 1.00173     |
| *medium*       | 0.00023       | 1.00508     | 1.00085     |
| *fine*         | 5e-05         | 1.00188     | 1.00022     |

| Id             | NMSE-vorticityMeanMag | MG-vorticityMeanMag | GV-vorticityMeanMag |
|----------------|-----------------------|---------------------|---------------------|
| *coarse*       | 0.76134               | 0.63784             | 4.56628             |
| *medium*       | 18.81835              | 1.00319             | 5.23865             |
| *fine*         | 0.11761               | 0.97533             | 2.48029             |



<p align="center">
    <img src="a<p align="center">
    <img src="validation/comparison/plot.png" width="90%" height="90%">
</p>
<p align="center">
    <img src="a<p align="center">
    <img src="validation/comparison/3d_plot_0.png" width="90%" height="90%">
</p>

### TODO:
- [x] prepare probes function object for mean quantities comparison (`UMeanMag`, `pMean`, `vorticityMeanMag`);
- [x] prepare setup for SA-URANS with AMR;
- [x] run SA-URANS without AMR on coarse grid;
- [ ] run SA-URANS with AMR on coarse grid (examples of resources optimization).

>[!NOTE]
>- `maxCourant` detected at 1.3 considering dataset setup and coarse grid
>- "set.." type of function objects do not work with "collated" `fileHandler`
>- `pMean` not suitable to compute MG and GV 
