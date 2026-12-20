#Feature2: Input subject and marks for students by Taranbir

#!/bin/bash

# Feature 2: Input subjects and marks
# Author: Taranbir Sekhon

enter_marks() {

    local count
    local subject
    local mark
    local i

    # Validate number of subjects
    while true
    do
       read -r -p "Enter number of subjects: " count || exit 0

        if [[ "$count" =~ ^[1-9][0-9]*$ ]]; then
            break
        else
            echo "Please enter a positive whole number."
        fi
    done

    # Initialize arrays
    subjects=()
    marks=()

    for ((i=0; i<count; i++))
    do
        # Input and validate subject name
        while true
        do
           read -r -p "Enter subject name: " subject || exit 0
            if [[ -n "$subject" ]]; then
                break
            else
                echo "Subject name cannot be empty."
            fi
        done

        # Input and validate marks
        while true
        do
            read -r -p "Enter marks out of 100: " mark || exit 0
            if [[ "$mark" =~ ^[0-9]{1,3}$ ]] &&
               [ "$mark" -le 100 ]; then
                break
            else
                echo "Invalid marks. Enter a number from 0 to 100."
            fi
        done

        # Store subject and marks
        subjects[$i]="$subject"
        marks[$i]=$((10#$mark))

    done

    echo "Subjects and marks entered successfully."
}
