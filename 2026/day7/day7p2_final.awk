BEGIN { split("", matrix) }
/ at / {
    split($4, xy, ",");
    # row NR states that 1 * p = x,y
    matrix[NR][$1] = 1;
    matrix[NR]["_x"] = int(xy[1]);
    matrix[NR]["_y"] = int(xy[2])
}
/ between / {
    # row NR states that ($4 + $6)/2 = $1
    matrix[NR][$1] = 2;
    matrix[NR][$4] = -1;
    matrix[NR][$6] = -1;
    matrix[NR]["_x"] = 0;
    matrix[NR]["_y"] = 0;
}
/ from / {
    split($3, xy, ",")
    # row NR states that $1 - $5 = $3
    matrix[NR][$1] = 1;
    matrix[NR][$5] = -1;
    matrix[NR]["_x"] = int(xy[1]);
    matrix[NR]["_y"] = int(xy[2]);
}

END {
    # time to get gaussian. Or, stop being gaussian. eliminate all the gaussian.
    #for(k in matrix) {
    #    s = ""; for(t in matrix[k]) { s = s " " t "=" matrix[k][t]} print s;
    #}
    #print "\n\n";
    for(k in matrix) {
        col = ""
        scale = 0
        for (col in matrix[k]) {
            if (col == "_x" || col == "_y") { continue; }
            if (matrix[k][col] != 0) { scale = matrix[k][col]; break }
        }
        if (scale == 0) { print "DEGENERATE"; continue }
        for (k2 in matrix[k]) { matrix[k][k2] /= scale }
        #s = col ":\t"; for(t in matrix[k]) { s = s " " t "=" matrix[k][t]} print s;
        for (k2 in matrix) {
            if (k == k2 || (! col in matrix[k2])) { continue }
            if (matrix[k2][col] == 0) { delete matrix[k2][col]; continue }
            #s = "\t"; for(t in matrix[k2]) { s = s " " t "=" matrix[k2][t]} print s;

            scale = matrix[k2][col]
            delete matrix[k2][col]
            for (k3 in matrix[k]) {
                if (k3 == col) { continue }
                if (!k3 in matrix[k2]) { matrix[k2][k3] = 0}
                matrix[k2][k3] -= scale * matrix[k][k3]
            }
        }
    }
    for(k in matrix) {
        if ("X" in matrix[k] && matrix[k]["X"] != 0) {
            #s = "Xfinal:\t"; for(t in matrix[k]) { s = s " " t "=" matrix[k][t]} print s;

            scale = matrix[k]["X"]
            print (matrix[k]["_x"]/scale)","(matrix[k]["_y"]/scale)
            exit
        }
    }
}
