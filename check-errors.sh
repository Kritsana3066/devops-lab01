#!/bin/bash

if [ ! -f "$1" ]; then
    echo "Error: File not found"
    exit 2
fi

grep -q "ERROR" "$1"
status=$?

if [ $status -eq 0 ]; then
    echo "Found errors"
    exit 1
elif [ $status -eq 1 ]; then
    echo "No errors found"
    exit 0
else
    echo "Error: Cannot read file"
    exit 2
fi
