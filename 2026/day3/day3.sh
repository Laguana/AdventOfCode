mkfifo /tmp/p{1,2,3,4,5,6}
< day3.in grep -b -n -o "#" | tee >(cut -d: -f2 | sed -e "s/$/%$(<day3.in head -n1 | wc -c)/g" | bc >/tmp/p1) | cut -d: -f1 | paste -d: - /tmp/p1 | tee /tmp/p2 >( sort -t: -k2 | tee /tmp/p3 | join -t: -j2 /tmp/p3 - | awk 'BEGIN { FS = ":" } { if($3-$2 > 0) print $2,$1,$3-$2}' | sort -k3 > /tmp/p5) | join -t: -j1 /tmp/p2 - | awk 'BEGIN { FS = ":" } { if($3-$2 > 0) print $1,$2,$3-$2}' | sort -k3 | tee /tmp/p6 | join -j3 - /tmp/p5 | awk '{ if ($2 == $4 && $3 == $5) {print $2,$3,$1}}' | join -j3 - /tmp/p6 | awk '{ if ($4 == $2 + $1 && $3 == $5) { print $0 }}' | wc -l


# This works, but the second last step takes 30 minutes of hammering awk...
#< day3.in grep -b -n -o "#" | tee >(cut -d: -f2 | sed -e "s/$/%$(<day3.in head -n1 | wc -c)/g" | bc >/tmp/p1) | cut -d: -f1 | paste -d: - /tmp/p1 | sed -e 's/$/:x/g' > /tmp/coords \
# && < /tmp/coords join -t: -j3 /tmp/coords - | awk 'BEGIN { FS=":" } {if ($2 != $4 || $3 != $5) { print $2 ":" $3,$4-$2,$5-$3}}' | sort | tee /tmp/pairs \
# && /tmp/pairs join /tmp/pairs - | awk '{if ($2 * $2 + $3 * $3 == $4 * $4 + $5 * $5 && ($2 ":" $3) != ($4 ":" $5) && ($2 * $4 + $3 * $5 == 0)) { print $1, $2 + $4, $3 + $5}}' | tr ':' ' ' | awk '{print ($1 + $3) ":" ($2 + $4), $1, $2}' | sort > /tmp/paired \
# && /tmp/pairs cut '-d ' -f1 | sort | join - /tmp/paired | tr ':' ' ' | awk '{if (($1 < $3 && $2 <= $4)) { print $0}}' | sort | uniq -c | wc -l

# This also takes a bit, but doesn't expand the input to 2 GB with joins at least
day3.in grep -b -n -o "#" | tee >(cut -d: -f2 | sed -e "s/$/%$(<day3.in head -n1 | wc -c)/g" | bc >/tmp/p1) | cut -d: -f1 | paste '-d ' - /tmp/p1 | awk '{x=$1; y=$2; for(pc in a) {split(pc, p, SUBSEP); dx = p[1] - x; dy = p[2] - y; for(pc2 in a) {if (pc == pc2) {break} split(pc2, p2, SUBSEP); dx2 = p2[1] - x; dy2 = p2[2] - y; if ((dx*dx + dy*dy == dx2*dx2 + dy2*dy2) && (dx*dx2 + dy*dy2 == 0) && (dx+dx2 < 0) && (x + dx + dx2, y + dy + dy2) in a) { print x ":" y, (x+dx+dx2) ":" (y+dy+dy2)}}}; a[x,y] = 1}' | wc -l

rm /tmp/p{1,2,3,4,5,6}
