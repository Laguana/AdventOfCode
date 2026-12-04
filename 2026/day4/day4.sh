# Each line of input is essentially an optimization problem
# each non-? with value v in position i is a constraint of the form k[i%n]=v
# where we have an unknown k of length n and we want to minimize n
# for part 1 at least the maximum n is 8 so we can try to solve it for fixed n from 1 to 8?

< day4.in awk '/./ {split($0, chars, ""); for(n = 1; n < 10; n++) {split("",a); for(i = 1; i <= n; i++) {a[i] = "?"} works = 1; for(i = 1; i <= length($0); i++) {k = (i-1)%n+1; if(chars[i] != "?"){if(a[k] == "?"){a[k] = chars[i]} else if(a[k] != chars[i]) {works = 0} }} if (works == 1) {key = ""; for(k in a) { key = key a[k]}; print key; next}}; print "BAILED", $0}' | tr -d '\n' | wc -c
< day4.in tr -d '\n' | awk '/./ {split($0, chars, ""); for(n = 1; n < 4000; n++) {split("",a); for(i = 1; i <= n; i++) {a[i] = "?"} works = 1; for(i = 1; i <= length($0); i++) {k = (i-1)%n+1; if(chars[i] != "?"){if(a[k] == "?"){a[k] = chars[i]} else if(a[k] != chars[i]) {works = 0; break} }} if (works == 1) {key = ""; for(k in a) { key = key a[k]}; print key; next}}; print "BAILED", $0}' | tr -d '\n' | wc -c
