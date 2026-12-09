BEGIN { split("",grid); rows = 0; split("",known); split("", obstacles) }
/./ {
    split($0, a, "");
    for (k in a) {
        grid[NR][k] = a[k];
        if (a[k] != ".") {
            known[NR","k] = 1
        }
        if (a[k] == "#") {
           obstacles[NR","k] = 1
        }
    }
    rows = NR
    width = length($0)
}

function get(y,x) {
    if (x < 1 || x > width || y < 1 || y > rows) {
        return "#"
    }
    return grid[y][x]
}

function down(c) {
    switch(c) {
    case "#":
    case "-":
    case "L":
    case "J":
        return 2
    case "|":
    case "F":
    case "7":
        return 1
    case ".":
        return 0
    }
}

function up(c) {
    switch(c) {
    case "#":
    case "-":
    case "F":
    case "7":
        return 2
    case "|":
    case "J":
    case "L":
        return 1
    case ".":
        return 0
    }
}

function left(c) {
    switch(c) {
    case "#":
    case "|":
    case "L":
    case "F":
        return 2
    case "-":
    case "J":
    case "7":
        return 1
    case ".":
        return 0
    }
}

function right(c) {
    switch(c) {
    case "#":
    case "|":
    case "7":
    case "J":
        return 2
    case "-":
    case "F":
    case "L":
        return 1
    case ".":
        return 0
    }
}



function force(y,x,    t,u,d,l,r) {
    t = get(y,x)
    if (t != ".") { return 0; }
    u = down(get(y-1,x))
    d = up(get(y+1,x))
    l = right(get(y,x-1))
    r = left(get(y,x+1))
    switch (u d l r) {
    case /^..22/:
    case /^11../: return "|"
    case /^22../:
    case /^..11/: return "-"
    case /^.2.2/:
    case /^1.1./: return "J"
    case /^2.2./:
    case /^.1.1/: return "F"
    case /^.22./:
    case /^1..1/: return "L"
    case /^2..2/:
    case /^.11./: return "7"
    }
    return 0
}

END {
    if (get(1,1) == ".") {grid[1][1] = "F"; known["1,1"] = 1}
    if (get(rows,1) == ".") {grid[rows][1] = "L"; known[rows",1"] = 1}
    if (get(1,width) == ".") {grid[1][width] = "7"; known["1,"width] = 1}
    if (get(rows,width) == ".") {grid[rows][width] = "J"; known[rows","width] = 1}

    more = 1
    while(more == 1) {
        #for (k in grid) {
        #    line = k "\t:"
        #    for (x in grid[k]) { line = line grid[k][x] }
        #    print line
        #}
        #print "\n\n"

        more = 0;
        split("",todo)

        for(k in known) {
            split(k, yx, ",")
            y = yx[1]
            x = yx[2]
            for(dx = -1; dx <= 1; dx+=2) {
                t = force(y,x+dx)
                if (t != 0) {
                    grid[y][x+dx] = t
                    todo[y","(x+dx)] = 1
                }
            }
            for(dy = -1; dy <= 1; dy+=2) {
                t = force(y+dy,x)
                if (t != 0) {
                    grid[y+dy][x] = t
                    todo[(y+dy)","x] = 1
                }
            }
        }
        split("",known)
        for(k in todo) { more = 1;known[k] = 1 }
    }

    cost = 0
    for (k in grid) {
        for (x in grid[k]) {
            switch(grid[k][x]){
            case "|": item = 2; break;
            case "-": item = 3; break;
            case "F": item = 5; break;
            case "7": item = 7; break;
            case "L": item = 11; break;
            case "J": item = 13; break;
            default: item = 0; break;
            }
            #print k, x, grid[k][x], item, (k + (x-1) * 1000)
            cost += item * (k + (x-1) * 1000)
        }
    }
    print cost
}
