/ at / { location[$1][0] = "abs"; location[$1][1] = $4 }
/ between / { location[$1][0] = "mid"; location[$1][1] = $4; location[$1][2] = $6; arg1[ }
/ from / { location[$1][0] ="rel"; location[$1][1] = $3; location[$1][2] = $5 }

function locate(l, a,b, t) {
    switch(location[l][0]) {
    case "mid":
        t = locate(location[l][1])
        if (t == "undef") { return "undef" }
        split(t, a, ",")
        t = locate(location[l][2])
        if (t == "undef") { "undef"; return "undef" }
        split(t, b, ",")
        location[l][1] = int((a[1]+b[1])/2) "," int((a[2]+b[2])/2)
        break
    case "rel":
        t = locate(location[l][2])
        if (t == "undef") { "undef"; return "undef" }
	split(t, a, ",")
	split(location[l][1], b, ",")
	location[l][1] =  (a[1] + b[1]) "," (a[2] + b[2])
        break
    case "abs":
        break
    default:
        return "undef"
    }
    location[l][0] = "abs";
    return location[l][1]
}

END {
    for(k in location) {
	print locate(k), k, location[k][0]
    }
}
