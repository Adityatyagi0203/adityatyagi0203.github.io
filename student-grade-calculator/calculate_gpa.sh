#!/bin/bash
# Feature 2: GPA Calculation by Aditya

get_points() {
    local grade="$1"

    case "$grade" in
        A|B|C|D|F) ;;
        *) grade=$(get_letter "$grade") || return 1 ;;
    esac

    case "$grade" in
        A) echo "4.0" ;;
        B) echo "3.0" ;;
        C) echo "2.0" ;;
        D) echo "1.0" ;;
        F) echo "0.0" ;;
    esac
}

calc_gpa() {
    local count=${#marks[@]}
    local i grade points
    total_grade_points=0
    gpa=""

    if [ "$count" -eq 0 ]; then
        echo "Please enter marks first."
        return 1
    fi

    for ((i=0; i<count; i++))
    do
        grade=$(get_letter "${marks[$i]}") || return 1
        points=$(get_points "$grade") || return 1

        total_grade_points=$((total_grade_points + ${points%.*}))

        echo "${subjects[$i]}: $grade ($points)"
    done

    gpa=$(awk "BEGIN {printf \"%.2f\", $total_grade_points / $count}")

    echo "Total Grade Points: $total_grade_points"
    echo "Overall GPA: $gpa"
}