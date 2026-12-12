#!/bin/bash
#Feature 2 = Grade Summary : display the total marks , average GPA , and final Score by Warren Nicholas Kho
show_summary() {
    if [ ${#marks[@]} -eq 0 ]; then
        echo "No marks entered yet. Choose option 1 first."
        return
    fi

    local count=${#marks[@]}
    local max=$((count * 100))
    local total=0 gpa_sum=0 pass=0 fail=0
    local m letter points status i

    echo
    printf "%-15s %-9s %-7s %-5s %-6s\n" "Subject" "Mark/100" "Grade" "GPA" "Status"
    echo "---------------------------------------------"
    for ((i=0; i<count; i++)); do
        m=${marks[$i]}
        letter=$(get_letter "$m")
        points=$(get_points "$m")

        if [ "$m" -ge "$PASS_MARK" ]; then
            status="PASS"; pass=$((pass + 1))
        else
            status="FAIL"; fail=$((fail + 1))
        fi

        total=$((total + m))
        gpa_sum=$(awk "BEGIN {print $gpa_sum + $points}")
        printf "%-15s %-9s %-7s %-5s %-6s\n" "${subjects[$i]}" "$m" "$letter" "$points" "$status"
    done
    echo "---------------------------------------------"

    local average percentage gpa
    average=$(awk "BEGIN {printf \"%.2f\", $total / $count}")
    percentage=$(awk "BEGIN {printf \"%.2f\", $total * 100 / $max}")
    gpa=$(awk "BEGIN {printf \"%.2f\", $gpa_sum / $count}")

    echo "Total: $total/$max | Average: $average | Percentage: $percentage%"
echo "GPA: $gpa | Passed: $pass | Failed: $fail"

# Integration correction: Display overall academic status
if [ "$fail" -eq 0 ]; then
    echo "Overall result: PASS"
else
    echo "Overall result: FAIL"
fi
}