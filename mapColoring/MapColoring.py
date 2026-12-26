import pandas as pd
import geopandas as gpd
import matplotlib.pyplot as plt
import numpy
import numpy as np
import sys
from matplotlib import cm

# Get input parameters or use defaults if not provided
if len(sys.argv) == 1:
    mapPath = "OH_unitsGrouped.shp"
    districtPath = "output1.txt"
    leanPath = "leansDemocrat.txt"
    joinKey = 'NEWNAME'
else:
    mapPath = sys.argv[1]
    districtPath = sys.argv[2]
    leanPath = sys.argv[3]
    joinKey = sys.argv[4]
stateMap = gpd.read_file(mapPath)
districtAssignmentF = open(districtPath, 'r')
leansDemocratF = open(leanPath, 'r')

# OPTIONAL FIX: Change map to fix VanWert
stateMap.loc[stateMap.index[stateMap[joinKey] == "Van Wert"],'NEWNAME'] = "VanWert"

# Update dataframe with assigned district value 
stateMap['DISTRICT'] = 0
DAlines = districtAssignmentF.readlines()
for line in DAlines:
    line = line.split()
    name = line[0]
    dist = line.index('1')
    stateMap.loc[stateMap.index[stateMap[joinKey] == name],'DISTRICT'] = dist

# Get information on which districts lean Democrat
leansDLines = leansDemocratF.readlines()
demDists = []
repDists = []
for line in leansDLines:
    line = line.split()
    if line[1] == '1':
        demDists.append(int(line[0]))
    else:
        repDists.append(int(line[0]))

# Get colors for dem and rep districts
dem_color_range = list(np.linspace(0.15, 1, len(demDists), endpoint=False))
rep_color_range = list(np.linspace(0.15, 1, len(repDists), endpoint=False))

dem_colors = [plt.get_cmap("Blues")(x) for x in dem_color_range]
rep_colors = [plt.get_cmap("Reds")(x) for x in rep_color_range]
color_dict = dict(zip(demDists, dem_colors))
color_dict.update(dict(zip(repDists, rep_colors)))

# Plot colored map
fig, ax = plt.subplots()
ax.axis('off')
for index, row in stateMap.iterrows():
    plot = stateMap[stateMap[joinKey] == row[joinKey]].plot(color=color_dict[row['DISTRICT']], edgecolor='black', linewidth=0.25, ax=ax)

# Save map
saveName = districtPath[:districtPath.find(".txt")] + '.pdf'
plt.savefig(saveName, bbox_inches='tight')
