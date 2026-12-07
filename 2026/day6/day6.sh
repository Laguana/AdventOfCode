# What if we just look at it, y'know?
# < day6.in awk 'BEGIN {FS="-"; print "graph {" } /-/ { n=$1; split($2, ns, ","); for (n2 in ns) { print n, "--", ns[n2]}} END { print "}"}' | neato -Tpdf -o out.pdf
< day6.in awk 'BEGIN {FS="-"; split("",connections,"")} /-/ { n=$1; split($2, ns, ","); for (n2 in ns) { connections[n][ns[n2]] = 1; connections[ns[n2]][n] = 1}} END { while(length(connections) > 1) {split("",toremove,""); for (k in connections) { if (length(connections[k]) < 4) { toremove[k] = 1}} for (k in toremove) {for(c in connections[k]) { delete connections[c][k]}; delete connections[k]}}; for (k in connections) { print k} }'

# Ok so suppose that we have laid things out in roughly a grid, but it is potentially flipped and rotated and scaled
# We need to translate things by x[1]-47 and y[1]-30, then we need to rotate in this new frame such that
# [a b] [x[2]-dx-47] = [29-47]   i.e. [a b] [x[2] - x[1]] = [-22]
# [c d] [y[2]-dy-30] = [59-30]        [c d] [y[2] - y[1]] = [29]
# and then we need to ensure that x[3] and y[3] map to 56, 35 which could be mirrored on the p2-p1 vector
# a dx12 + b dy12 = -22
# c dx12 + d dy12 = 29
# a dx13 + b dy13 = 9
# c dx13 + d dy13 = 5
# This is solvable, with the caveat that I don't know if the grid we are starting with is going to be affine enough
# If we instead construct the grid manually such that we know it is an axis aligned grid with unit steps,
# but we don't know the orientation or whether it is right or left handed
# then we can use the 3 datapoints to fix that.
< day6.in awk -f day6p2.awk
