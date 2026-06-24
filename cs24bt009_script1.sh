#!/bin/bash
FILE="employees.csv"
echo "(i) The details of 2-5 employees are :"
sed -n '2,5p' "$FILE" | column -t -s,
echo "(ii) The details of last 5 employees in descending order using Employee ID are :"
tail -n 5 "$FILE" | sort -t',' -k1,1nr | column -t -s,
echo "(iii) Extracting FIRST_NAME and SALARY columns :"
cut -d',' -f2,8 "$FILE" | column -t -s,
echo "(iv) Employees sorted by SALARY in descending order"
tail -n +2 "$FILE" | cut -d',' -f2,8 | sort -t',' -k2,2nr | column -t -s,
echo "(v) The top 3 employees with the highest salaries are :"
tail -n +2 "$FILE" | cut -d',' -f2,8 | sort -t',' -k2,2nr | head -n 3 | column -t -s,
