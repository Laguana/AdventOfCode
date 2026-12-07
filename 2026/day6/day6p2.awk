BEGIN {FS="-"; split("",connections,""); split("",coordinates,"")}
/-/ { n=$1; split($2, ns, ","); for (n2 in ns) { connections[n][ns[n2]] = 1; connections[ns[n2]][n] = 1}}
END {
    split("",next_line,"");
    for (k in connections) {
        if (length(connections[k]) == 2) {
            origin = k;
            x=0;
            y=0;
            coordinates[k][0] = x;
            coordinates[k][1] = y;
            next_line[k] = 1;
            for (k2 in connections[k]) {
                nxt = k2;
                break
            }
            break
        }
    }

    while(length(connections[nxt]) == 3) {

    next_line[nxt] = 1;
        x = x+1;
        coordinates[nxt][0] = x;
        coordinates[nxt][1] = y;
        for (candidate in connections[nxt]) {
            if (candidate in coordinates) {continue}
            if (length(connections[candidate]) == 4) { continue}
            nxt = candidate;
            break
        }
    }
    next_line[nxt] = 1;
    coordinates[nxt][0] = x+1; coordinates[nxt][1] = 0;

    done = 0
    while(done == 0) {
        split("",this_line);
        for(k in next_line) {this_line[k] = 1}
        split("",next_line);
        for(k in this_line) {
            n = 0
            for (k2 in connections[k]) {
                if (k2 in coordinates) { continue }
                n = k2
            }
            if (n == 0) { done = 1; break }
            coordinates[n][0] = coordinates[k][0];
            coordinates[n][1] = coordinates[k][1]+1;
            next_line[n] = 1;
        }
    }

    ix = 0; iy = 1;
    dx12 = coordinates[1][0] - coordinates[2][0];
    if (dx12 == 29 || dx12 == -29) { ix = 1; iy = 0;}

    dx12 = coordinates[1][ix] - coordinates[2][iy];
    dy12 = coordinates[1][ix] - coordinates[2][iy];

    if (dx12 < 0) {
        for (k in coordinates) {coordinates[k][ix] = -coordinates[k][ix]}
    }
    if (dy12 > 0) {
        for (k in coordinates) {coordinates[k][iy] = -coordinates[k][iy]}
    }

    dx = 47-coordinates[1][ix]
    dy = 30-coordinates[1][iy]

    print coordinates[2026][ix] + dx "," coordinates[2026][iy] + dy
}
