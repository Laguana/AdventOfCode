 yes roygbv | head -c $(<day2.in wc -c | tr -d '\n' | cat - <(echo "*7+6") | bc) | tr -d '\n' | grep -m1 -o $(< day2.in sed -e 's/\(.\)/[^\1]*\1/g' | cat <(echo -n "^r") -) | head -n1 | tr -d '\n' | wc -c | tr -d '\n' | cat - <(echo "-1") | bc
 yes roygbv | head -c $(<day2.in wc -c | tr -d '\n' | cat - <(echo "*7+6") | bc) | tr -d '\n' | grep -m1 -o $(< day2.in tr 'roygbv' 'afedcb' | sed -e 's/\(.\)/\1\n/g' | sort | tr 'afedcb' 'roygbv' | tr -d '\n' | sed -e 's/\(.\)/[^\1]*\1/g' | cat <(echo -n "^r") -) | head -n1 | tr -d '\n' | wc -c | tr -d '\n' | cat - <(echo "-1") | bc

echo "Alternate part 2:"
< day2.in sed -e 's/\(.\)/\1\n/g' | sort | tr 'roygbv' 'abcdef' | uniq -c | awk ' BEGIN { extra = 0;l["a"] =0; l["b"] = 1; l["c"] = 2; l["d"] = 3; l["e"] = 4; l["f"] = 5; mod = l["a"]} / [abcdef]/ {print ($1-1) * 6; extra = extra + 6 - (l[$2]-mod); mod = l[$2]} END {print extra}' | tr '\n' '+' | head -c -1  | cat - <(echo "") | bc
