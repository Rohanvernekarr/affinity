curl -s "https://www.amfiindia.com/spages/NAVAll.txt" -o NAVAll.txt

# Extract the  Scheme name and Net Asset Value and convert to TSV
awk -F';' 'NR==1 {print "Scheme Name\tNet Asset Value"; next} 
           NF>=5 && $4 !~ /^[[:space:]]*$/ && $5 ~ /^[0-9]+(\.[0-9]+)?$/ {
             print $4 "\t" $5
           }' NAVAll.txt > nav_output.tsv

echo "Data extracted to nav_output.tsv"
