#!/bin/bash

read -p "Enter the directory containing log files: " LOG_DIR

if [ ! -d "$LOG_DIR" ]; then
    echo "Directory does not exist."
    exit 1
fi

find "$LOG_DIR" -type f -name "*.log" -delete

echo "All .log files have been deleted from $LOG_DIR."
