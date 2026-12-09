/Seed:/ { seed = $2; seedlen = length(seed) }
/start:/ { start = $3 }
/length:/ { len = $3 }

function tri(x,   t, i) {
    t = 1; i = 1;
    while(t < x) {
        t += ++i;
    }
    return i "," t-x
}

function val_at(idx,   t, iteration) {
    if (idx <= seedlen) { return substr(seed, idx, 1) }
    t = idx - seedlen
    # The string starts with s1 characters;
    # character at position s1+1 comes from position 1 in s1, forming string s2
    # character at position s2+1 and s2+2 come from position 3 and 2 in s1, forming string s3
    # character at position s3+1 and s3+2 and s2+3 come from position 5, 4, 3 forming string s4
    # ...
    # character at position si+k for 1 <= k <= i comes from position i+(i-k) in si
    split(tri(t), iteration, ",")
    return val_at(iteration[1] + iteration[2])
}

function solve(begin,   i, ret) {
    ret = ""
    for(i = begin; i < begin+len; i++) {
        ret = ret val_at(i)
    }
    print ret
}

END {
    solve(start)
    solve(100000000000000 + start)
}
