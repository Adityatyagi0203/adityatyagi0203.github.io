#!/bin/bash
# Feature 1: Letter Grade Conversion by Aditya

get_letter() {
    local mark="$1"

    if ! [[ "$mark" =~ ^[0-9]{1,3}$ ]] || [ "$mark" -gt 100 ]; then
        echo "Invalid mark." >&2
        return 1
    fi

    if [ "$mark" -ge 80 ]; then
        echo "A"
    elif [ "$mark" -ge 70 ]; then
        echo "B"
    elif [ "$mark" -ge 60 ]; then
        echo "C"
    elif [ "$mark" -ge 50 ]; then
        echo "D"
    else
        echo "F"
    fi
}