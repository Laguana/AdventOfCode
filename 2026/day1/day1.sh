< day1.in sort -n | uniq -c | sort -rn | head -n3 | awk '{ print $2 }' | tr -d '\r' | tr '\n' '*' | sed 's/[*]$/\n/' | bc
< day1.in sort -n | uniq -c | sort -n | head -n3 | awk '{ print $2 }' | tr -d '\r' | tr '\n' '*' | sed 's/[*]$/\n/' | bc
