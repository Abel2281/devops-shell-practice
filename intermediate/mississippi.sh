
#!/bin/bash


############################################
# Author: Abel S Mathew
# Date: 11th-June-2026
#
# This program outputs the no of 's' in the word mississippi
###########################################

word="mississippi"

count=$(echo $word | grep -o "s" | wc -l)

echo "Number of 's': $count"
