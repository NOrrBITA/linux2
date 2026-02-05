#!/bin/bash
if [ "$#" -ne 1 ]; then
    echo "Error: Please provide a log file path."
    exit 1
fi
log_file=$1
if [[ ! -f "$log_file" || ! -r "$log_file" ]]; then
    echo "Error: File does not exist or is not readable."
    exit 1
fi
total_entries=$(wc -l < "$log_file")
info_count=$(grep -c "INFO" "$log_file")
warn_count=$(grep -c "WARNING" "$log_file")
error_count=$(grep -c "ERROR" "$log_file")
recent_error=$(grep "ERROR" "$log_file" | tail -1)
report_file="logsummary_$(date +%Y-%m-%d).txt"
{
    echo "Log Analysis Report"
    echo "Total entries: $total_entries"
    echo "INFO: $info_count"
    echo "WARNING: $warn_count"
    echo "ERROR: $error_count"
    echo "Most recent error: $recent_error"
} > "$report_file"
cat "$report_file"