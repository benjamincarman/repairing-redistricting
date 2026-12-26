param N; #number of units in the state

param M;  #number of electoral districts

set Units; #the set of state units

set Districts := 1..M;  #the set of districts

param p{i in Units, j in Districts} binary;
#is 1 if unit i can be included in district j

set possiblePairs := {i in Units, j in Districts: p[i,j] == 1};
#set of possible unit/district pairings

param dist{i in Units, k in Units} integer;
#distance between units i and j measured by how many adjacent units away i is from j

param maxDist; #maximum allowable distance between two units in a district

param maxCut; #maximum number of cut edges in district plan

param dem{i in Units}; #the number of Democrat voters in a unit

param rep{i in Units}; #the number of Republican voters in a unit

param vot{i in Units} := dem[i] + rep[i];
#the number of total Democrat and Republican voters in unit

param LARGE := sum{i in Units}vot[i]; #sum of all voters in state

param targDem := round(((sum{i in Units}dem[i]) / (sum{i in Units}vot[i])) * M);
#proportion of democrat voters multiplied by total number of districts

param targPop := round((sum{i in Units}vot[i]) / M);

param epsilon; #a tuning parameter for the allowable error of actual Democrat districts from the ideal

var y{j in Districts} binary;
#is 1 if more Democrats in a district, 0 if not

var s{i in Units, k in Units: dist[i,k] == 1} binary;
#is 1 if neighboring units i and j are in the same district

set possibleSameDistrict{i in Units, k in Units: dist[i,k] == 1} :=
	{j in Districts: p[i,j] == 1 and p[k,j] == 1};

var w{i in Units, k in Units, j in possibleSameDistrict[i,k]: dist[i,k] == 1} binary;
#auxiliary variable for cut edge constraint

var x{i in Units, j in Districts: p[i,j] == 1} binary;
#is 1 if unit i is chosen for district j

var z; #the largest difference from target population among all districts

minimize LargestDifference: z;

subject to zIsLargestDifferencePos{j in Districts}:
	z >= (sum{(i,j) in possiblePairs}x[i,j]*vot[i]) - targPop;

subject to zIsLargestDifferenceNeg{j in Districts}:
 	z >= targPop - (sum{(i,j) in possiblePairs}x[i,j]*vot[i]);

subject to Exactly1DistrictPerUnit{i in Units}:
	sum{(i,j) in possiblePairs}x[i,j]=1;

set bridgeUnits{k in Units, l in Units, d in 2..maxDist: dist[k,l] == d} :=
	{i in Units: (dist[i,k] == 1 and dist[i,l] == d - 1) or (dist[i,k] == d - 1 and dist[i,l] == 1)};

subject to unitBridge{k in Units, l in Units, j in Districts, d in 2..maxDist:
												dist[k,l] == d and p[k,j] == 1 and p[l,j] == 1}:
	sum{i in bridgeUnits[k,l,d]: p[i,j] == 1}x[i,j] >= x[k,j] + x[l,j] - 1;

subject to setOneIfLeansDemocrat{j in Districts}:
	LARGE * y[j] >= sum{(i,j) in possiblePairs}(x[i,j]*dem[i] - x[i,j]*rep[i]);

subject to setZeroIfLeansRepublican{j in Districts}:
	LARGE * (1 - y[j]) >= sum{(i,j) in possiblePairs}(x[i,j]*rep[i] - x[i,j]*dem[i]);

subject to lessThanMaxDemocratDistricts:
	sum{j in Districts}y[j] <= targDem + epsilon;

subject to greaterThanMinDemocratDistricts:
	sum{j in Districts}y[j] >= targDem - epsilon;

subject to maxDistance{i in Units, k in Units, j in Districts:
											 p[i,j] == 1 and p[k,j] == 1 and dist[i,k] > maxDist}:
	x[i,j] + x[k,j] <= 1;

subject to setSSameDistrict{i in Units, k in Units, j in Districts:
								dist[i,k] == 1 and p[i,j] == 1 and p[k,j] == 1}:
	s[i,k] >= x[i,j] + x[k,j] - 1;

subject to setSDifferentDistrict{i in Units, k in Units, j in Districts:
										 dist[i,k] == 1 and p[i,j] == 1 and p[k,j] == 1}:
	s[i,k] <= 0.5 * (x[i,j] + x[k,j]) + (1 - w[i,k,j]);

subject to setY{i in Units, k in Units: dist[i,k] == 1}:
	sum{j in possibleSameDistrict[i,k]}w[i,k,j] >= 1;

subject to maxCutEdges:
	sum{i in Units, k in Units: dist[i,k] == 1}(1-s[i,k]) <= maxCut;

#Extras

#var v; #number of uncut edges

#maximize uncutEdges: v;

#subject to vPos:
# v >= sum{i in Units, k in Units: dist[i,k] == 1}s[i,k];

#subject to vNeg:
# v <= sum{i in Units, j in Units: dist[i,j] == 1}s[i,j];

#subject to minUncutEdges:
#	sum{i in Units, k in Units: dist[i,k] == 1}s[i,k] >= 250;

#subject to minUncutEdges:
#	sum{i in Units, k in Units: dist[i,k] == 1}s[i,k] >= 10;

#subject to setz:
#	z <= 50000;
