#!/bin/bash
file="marks.txt"
passed_all=0
failed_one=0
echo "Students who passed in ALL subjects:"
while IFS=',' read -r roll name m1 m2 m3
do
    fail_count=0
    if [ "$m1" -lt 33 ]; then ((fail_count++)); fi
    if [ "$m2" -lt 33 ]; then ((fail_count++)); fi
    if [ "$m3" -lt 33 ]; then ((fail_count++)); fi
    if [ "$fail_count" -eq 0 ]; then
        echo "$name"
        ((passed_all++))
    fi
done < "$file"
echo ""
echo "Students who failed in exactly ONE subject:"
while IFS=',' read -r roll name m1 m2 m3
do
    fail_count=0
    if [ "$m1" -lt 33 ]; then ((fail_count++)); fi
    if [ "$m2" -lt 33 ]; then ((fail_count++)); fi
    if [ "$m3" -lt 33 ]; then ((fail_count++)); fi
    if [ "$fail_count" -eq 1 ]; then
        echo "$name"
        ((failed_one++))
    fi
done < "$file"
echo ""
echo "Summary:"
echo "Passed all: $passed_all"
echo "Failed in one: $failed_one"