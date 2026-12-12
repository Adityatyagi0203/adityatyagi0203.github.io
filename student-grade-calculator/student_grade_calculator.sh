#!/bin/bash
# Project: Student Grade Calculator
# Course: CPAN-133 - Operating Systems
# Team: Alpha
# Team Lead: Aditya

# Shared variables
subjects=()
marks=()
total=0
average=0
percentage=0
total_grade_points=0
gpa=0
PASS_MARK=50

# Validate command-line arguments
if [ "$#" -gt 1 ]; then
    echo "Usage: bash student_grade_calculator.sh [pass_mark]"
    exit 1
fi

if [ "$#" -eq 1 ]; then
    if [[ "$1" =~ ^[0-9]{1,3}$ ]] && [ "$1" -le 100 ]; then
        PASS_MARK=$((10#$1))
    else
        echo "Invalid passing mark. Enter a number from 0 to 100."
        exit 1
    fi
fi

# Locate the project directory
SCRIPT_DIR=$(cd "$(dirname "$0")" && pwd) || exit 1

# Load all team members' functions
source "$SCRIPT_DIR/input_marks.sh" || exit 1
source "$SCRIPT_DIR/calculate_totals.sh" || exit 1
source "$SCRIPT_DIR/letter_grade.sh" || exit 1
source "$SCRIPT_DIR/calculate_gpa.sh" || exit 1
source "$SCRIPT_DIR/pass_fail.sh" || exit 1
source "$SCRIPT_DIR/grade_summary.sh" || exit 1

# Main interactive menu
while true
do
    echo
    echo "=========================================="
    echo "        STUDENT GRADE CALCULATOR"
    echo "                TEAM ALPHA"
    echo "=========================================="
    echo "Passing Mark: $PASS_MARK"
    echo
    echo "1. Enter subjects and marks"
    echo "2. Calculate total, average and percentage"
    echo "3. Calculate GPA and letter grades"
    echo "4. Check pass/fail status"
    echo "5. Display final grade summary"
    echo "6. Exit"
    echo "=========================================="

    read -r -p "Enter your choice: " choice || break

    case "$choice" in
        1) enter_marks ;;
        2) calc_totals ;;
        3) calc_gpa ;;
        4) check_status ;;
        5) show_summary ;;
        6)
            echo "Thank you for using Student Grade Calculator!"
            break
            ;;
        *)
            echo "Invalid choice. Please select 1 to 6."
            ;;
    esac
done