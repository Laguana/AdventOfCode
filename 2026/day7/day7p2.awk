BEGIN { split("", location); split("", mentions); split("", between); split("", from); split("", froms); split("", betweens); split("",mention); split("",all); split("",eq); n = 0}
/ at / { location[$1] = $4 }
/ between / {
    betweens[$1] = 1
    l = n++
    between[$1][l][0] = $4
    between[$1][l][1] = $6
    l2 = n++
    mention[$4] = 1
    mentions[$4][l2][0] = "between"
    mentions[$4][l2][1] = $1
    mentions[$4][l2][2] = l

    l2 = n++
    mention[$6] = 1
    mentions[$6][l2][0] = "between"
    mentions[$6][l2][1] = $1
    mentions[$6][l2][2] = l

    all[$1] = 1;
    all[$4] = 1;
    all[$6] = 1;
}

/ from / {
    froms[$1] = 1
    l = n++
    from[$1][l][0] = $3
    from[$1][l][1] = $5
    l2 = n++
    mention[$5] = 1
    mentions[$5][l2][0] = "from"
    mentions[$5][l2][1] = $1
    mentions[$5][l2][2] = l

    all[$1] = 1;
    all[$5] = 1;
}

END {
    split("",todo);
    for(k in location) {todo[k] = 1; delete all[k]; print k, "known", location[k]}
    more = 1
    while(more) {
        split("", after)
        for(k in todo) {
            if (k == "X") { print location[k]; exit }
            delete todo[k]
            split(location[k], lk, ",")
            if (k in froms) {
            for (i in from[k]) {
                other = from[k][i][1]
                if (other in location) { continue }
                split(from[k][i][0], offset)
                location[other] = (lk[1] + offset[1]) "," (lk[2] + offset[2])
                after[other] = 1
                print other, "known", location[other]
            }}
            if (k in betweens) {
            for (i in between[k]) {
                left = between[k][i][0]
                right = between[k][i][0]
                if (left in location && ! right in location) {
                    split(location[left], lknown, ",")
                    unknown = right
                } else if (right in location && ! left in location) {
                    split(location[right], lknown, ",")
                    unknown = left
                } else {
                    continue
                }
                dx = lk[1] - lknown[1]
                dy = lk[2] - lknown[2]
                location[unknown] = (lk[1] + dx) "," (lk[2] + dy)
                after[unknown] = 1
                print unknown, "known", location[unknown]
            }}
            if (k in mention) {
            for (i in mentions[k]) {
                switch(mentions[k][i][0]) {
                case "from":
                    idx1 = mentions[k][i][1]
                    if (idx1 in location) { continue }
                    idx2 = mentions[k][i][2]
                    split(from[idx1][idx2][0], offset, ",")
                    location[idx1] = (lk[1] - offset[1]) "," (lk[2] - offset[2])
                    after[idx1] = 1
                    print idx1, "known", location[idx1]
                    break
                case "between":
                    mid = mentions[k][i][1]
                    idx2 = mentions[k][i][2]
                    left = between[mid][idx2][0]
                    right = between[mid][idx2][1]
                    if (left == k) { other = right } else { other = left }
                    if (mid in location) {
                        if (other in location) { continue }
                        split(location[mid], lknown, ",")
                        dx = lknown[1] - lk[1]
                        dy = lknown[2] - lk[2]
                        location[other] = (lknown[1] + dx) "," (lknown[2] + dy)
                        after[other] = 1
                        print other, "known", location[other]
                    } else {
                        if (! other in location) { continue }
                        split(location[other], lknown, ",")
                        location[mid] = int((lk[1] + lknown[1])/2) "," int((lk[2] + lknown[2])/2)
                        after[mid] = 1
                        print mid, "known", location[mid]
                    }
                }
            }}
        }
        delete todo
        split("",todo)
        more = 0
        for (k in after) { todo[k] = 1; delete all[k]; more = 1}
    }
    for (k in all) { print k, "unknown" }
}
