#Feature1 : Determine the pass and fail Status by Warren Nicholas
#!/bin/bash
# Feature 1 : Determine the pass and fail status by Warren Nicholas

check_status() {
    if [ ${#marks[@]} -eq 0 ]; then
        echo "No marks entered yet. Choose option 1 first."
        return  
    fi

    local pass_count=0 fail_count=0 status

    echo
    printf "%-15s %-6s %-6s\n" "Subject" "Mark" "Status"
    echo "-----------------------------"
    for ((i=0; i<${#marks[@]}; i++)); do
        if [ "${marks[$i]}" -ge "$PASS_MARK" ]; then
            status="PASS"
            pass_count=$((pass_count + 1))
        else
            status="FAIL"
            fail_count=$((fail_count + 1))
        fi
        printf "%-15s %-6s %-6s\n" "${subjects[$i]}" "${marks[$i]}" "$status"
    done
    echo "-----------------------------"
    echo "Passed: $pass_count | Failed: $fail_count"

    if [ "$fail_count" -eq 0 ]; then
        echo "Overall result: PASS"
    else
        echo "Overall result: FAIL"
    fi
}