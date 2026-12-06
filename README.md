# GROMACS-analysis
MATLAB scripts for analyzing and plotting GROMACS MD simulation data (PCA, free energy landscapes)
paste this in:

# PCA and Free Energy Landscape plots (GROMACS + MATLAB)

MATLAB script to visualize PCA results from GROMACS MD trajectories.

**Input:** `pca2d.xvg` - 2D projection of a trajectory onto PC1 and PC2 (from `gmx anaeig`)

**What it does:**
- Scatter plot of PC1 vs PC2, colored by time
- 2D histogram (free energy landscape style projection)
- Exports `PCA_PC1_PC2.png` (300 dpi) and `.fig`

**Usage:** put `pca2d.xvg` in the same folder and run `pca_plot.m`


## H-bond time series plot

*Input:* hbond-num.xvg - hydrogen bond count over time (from gmx hbond -num)

Plots the number of protein-ligand hydrogen bonds vs time and exports HBonds.png (600 dpi).

## MM-GBSA energy components

*Input:* FINAL_RESULTS.csv with columns Frame, VDW, EEL, POLAR, SASA, TOTAL

Plots each MM-GBSA energy component over the trajectory, with a moving average on the total binding energy. Exports MMGBSA_Components.png (600 dpi).


## MM-GBSA total binding energy

**Input:** `FINAL_RESULTS.csv` with a TOTAL column (Frame column optional)

Plots the total binding free energy over the trajectory with a moving average and mean line, and prints mean +/- SD. Exports `MMGBSA_Total.png` (600 dpi) and `.fig`
