# Map Coloring

Python/GeoPandas script for rendering colored Ohio congressional district maps from AMPL/Gurobi solver outputs. Districts leaning Democrat are shaded in blue and districts leaning Republican are shaded in red.

## Dependencies

- Python 3
- `geopandas`, `pandas`, `matplotlib`, `numpy`

## Usage

```bash
python MapColoring.py <shapefile.shp> <district_assignments.txt> <leans_democrat.txt> <join_key>
```

Example using the included Dataset 2 shapefile:

```bash
python MapColoring.py shapefiles/dataset2/OH_countiesMixedPlacesGroupedPretty.shp district_assignments.txt leans_democrat.txt NEWNAME
```

## Included Shapefiles

- `shapefiles/dataset1/OH_countiesMixedPlacesGrouped3BiggestPretty.shp` — Ohio counties with the 3 most populous counties split (Dataset 1: Maps 6 & 7)
- `shapefiles/dataset2/OH_countiesMixedPlacesGroupedPretty.shp` — Ohio counties with the 9 most populous counties split evenly (Dataset 2: Map 8)
