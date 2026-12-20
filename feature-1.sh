#Feature1:Calculating the avg score by Taranbir.

#!/bin/bash

# Author: Taranbir Sekhon
# Calculate total, average and percentage

calc_totals() {

    local count=${#marks[@]}
    local mark
    local max_total

    if [ "$count" -eq 0 ]; then
        echo "Please enter marks first."
        return 1
    fi

    total=0
    
    for mark in "${marks[@]}"
    do
        total=$((total + 10#$mark))
    done

    max_total=$((count * 100))

    average=$(awk "BEGIN {printf \"%.2f\", $total / $count}")

    percentage=$(awk "BEGIN {printf \"%.2f\", ($total / $max_total) * 100}")

    echo "Total Marks: $total/$max_total"
    echo "Average: $average"
    echo "Percentage: $percentage%"
}
