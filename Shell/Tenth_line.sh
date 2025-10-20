# Read from the file file.txt and output the tenth line to stdout.
#!/bin/bash

#Solution 1:
sed -n '10p' file.txt

#Solution 2:
# awk 'NR==10' file.txt

#Solution 3:
# count=0
# while IFS= read -r line; do
#   ((count++))
#   if [ "$count" -eq 10 ]; then
#     echo "$line"
#     break
#   fi
# done < file.txt
