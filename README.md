# Repairing Redistricting

**Using an Integer Linear Programming Model to Optimize Fairness in Congressional Districts**

- **Author:** Benjamin A. Carman
- **Thesis Advisor:** Dr. Vardges Melkonian (Department of Mathematics, Ohio University)
- **Degree:** B.S. in Mathematics, Honors Tutorial College, Ohio University (May 2021)
- **Published Thesis:** [OhioLINK ETD Center](https://etd.ohiolink.edu/acprod/odb_etd/etd/r/1501/10?clear=10&p10_accession_num=ouhonors1619177994406176) | [PDF in this repo](RepairingRedistrictingThesis.pdf)
- **Portfolio Page:** [bens.life/technical-projects](https://www.bens.life/technical-projects)

![Ohio Congressional District Plan — Dataset 2 (Map 8)](results/map8-dataset2-D6C110.png)

## Overview

This repository contains the Integer Linear Programming (ILP) optimization model, Ohio datasets, data-preparation notebooks, map-coloring scripts, and flagship results from my 2021 senior thesis.

The AMPL model minimizes maximum population deviation across districts while constraining for:
- **Contiguity** (bridge-unit connectivity constraints)
- **Discrete compactness** (maximum unit-to-unit graph distance `maxDist` and maximum cut edges `maxCut`)
- **Proportional partisan fairness** (limiting the Democratic/Republican district split to within `epsilon` of the statewide vote proportion)

Evaluated on Ohio (2016 presidential election baseline, where 43.2% voted Democrat and 51.3% Republican, vs. Ohio's 2012–2022 plan with a 4–12 split and 142 cut edges):

| Thesis Result | Dataset | `maxDist` | Cut Edges (`maxCut` in AMPL*) | Max Pop Deviation | Dem / Rep Split (Target 7/9) |
|---|---|---:|---:|---:|---:|
| [Map 6](results/map6-dataset1-D5C110.png) | Dataset 1 (3 densest counties split) | 5 | 110 (`220`) | 7.3% | 6 / 10 |
| [Map 7](results/map7-dataset1-D6C110.png) | Dataset 1 (3 densest counties split) | 6 | 109 (`220`) | 7.3% | 6 / 10 |
| [Map 8](results/map8-dataset2-D6C110.png) | Dataset 2 (9 densest counties split) | 6 | 109 (`220`) | 5.6% | 6 / 10 |

*\*Each undirected cut edge is counted in both directions `(i, k)` and `(k, i)` in the AMPL constraint, so `maxCut = 220` in the `.dat` file corresponds to 110 undirected cut edges.*

> **Note on earlier work:** The original Fall 2019 county-level tutorial version of this repository (including the earlier C++ OpenCV map colorer and 2019 draft report) is preserved at tag [`v1-2019-paper`](../../tree/v1-2019-paper).

## Repository Structure

```text
.
├── RepairingRedistrictingThesis.pdf   # Official published 82-page thesis PDF
├── model/                             # Final AMPL ILP model, run commands, and Datasets 1 & 2
├── dataPrep/                          # GeoPandas notebooks & QGIS project for building Ohio units
├── shortestDistances/                 # C++ Dijkstra distance matrix generator + grouped matrices
├── mapColoring/                       # Python/GeoPandas map renderer + Ohio unit shapefiles
└── results/                           # Flagship thesis outputs (Maps 6, 7, and 8: logs, PDFs, PNGs)
```

## Running the Model

The model in `model/redistrictingAMPLModelCompact.mod` was solved using **Gurobi** via a local AMPL installation or the [NEOS Server](https://neos-server.org/neos/solvers/lp:Gurobi/AMPL.html):

```bash
ampl model/redistrictingAMPLModelCompact.mod model/dataset1-3-counties-split.dat model/redistrictingAMPLCommands.run
```

For Dataset 2 (`model/dataset2-9-counties-split.dat`), uncomment the `bestobjstop 19000` option in `model/redistrictingAMPLCommands.run` to match the early-stopping run that produced Map 8.
