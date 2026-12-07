/ at / { location[$1][0] = "abs"; location[$1][1] = $4 }
/ between / { location[$1][0] = "mid"; location[$1][1] = $4; location[$1][2] = $6 }
/ from / { location[$1][0] ="rel"; location[$1][1] = $3; location[$1][2] = $5 }

function locate(l, a,b, t) {
    switch(location[l][0]) {
    case "mid":
        split(locate(location[l][1]), a, ",")
        split(locate(location[l][2]), b, ",")
        location[l][1] = int((a[1]+b[1])/2) "," int((a[2]+b[2])/2)
        break
    case "rel":
        t = locate(location[l][2])
	split(t, a, ",")
	split(location[l][1], b, ",")
	location[l][1] =  (a[1] + b[1]) "," (a[2] + b[2])
        break
    }
    location[l][0] = "abs";
    return location[l][1]
}

END {
    print locate("SHOVEL")
}
