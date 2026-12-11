BEGIN { acc = 2026 }
/ = acc / {
    n = $5;
    cond = 1
    switch($8){
    case ">": cond = int(acc) > int($9); break
    case "<": cond = int(acc) < int($9); break
    }
    if (cond) {
        acc += n
    }
    #print $0 "\t" acc, cond, n, $8, $9
}
/ - acc/ {
    n = $3;
    cond = 1
    switch($8){
    case ">": cond = int(acc) > int($9); break
    case "<": cond = int(acc) < int($9); break
    }
    if (cond) {
        acc = n - acc
    }
    #print $0 "\t" acc, cond, n, $8, $9
}

END { print acc }
