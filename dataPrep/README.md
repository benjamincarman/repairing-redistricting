# Data Preparation

This directory contains the Jupyter notebooks (outputs stripped) and QGIS project used to construct the two Ohio redistricting datasets evaluated in the thesis:

- **`GenOHCounties.ipynb`** — Builds the base Ohio county-level unit geometries.
- **`GenCountiesMixedPlaces.ipynb`** — Combines counties with manually grouped municipal/place sub-units to split the densest counties (3 counties for Dataset 1; 9 counties for Dataset 2).
- **`OHPrecinctDataPrep.ipynb`** — Joins precinct-level 2016 election totals (via MGGG/maup workflows) onto the grouped base units, computes unit adjacency, and exports the AMPL `.dat` inputs.
- **`unitsWLabels.qgz`** — QGIS project used to inspect and label the grouped units.

Raw Census TIGER/Line and MGGG Ohio precinct shapefiles (~1.2 GB) are omitted from version control. The processed unit shapefiles used to render the final maps are included under `../mapColoring/shapefiles/`, and the resulting AMPL data files are in `../model/`.
