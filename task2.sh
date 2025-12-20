#!/bin/bash

# Permission Cleanup Tool
# Fixes overly open permissions inside a directory

TARGET_DIR="$1"

if [ -z "$TARGET_DIR" ]; then
    echo "Usage: $0 <directory>"
    exit 1
fi

if [ ! -d "$TARGET_DIR" ]; then
    echo "Error: Directory does not exist"
    exit 2
fi

echo "Scanning directory: $TARGET_DIR"
echo "---------------------------------"

find "$TARGET_DIR" -type d | while read dir; do
    perm=$(stat -c "%a" "$dir")

    case "$perm" in
        755|777)
            chmod 750 "$dir"
            echo "Fixed DIR  : $dir ($perm → 750)"
            ;;
    esac
done

find "$TARGET_DIR" -type f | while read file; do
    perm=$(stat -c "%a" "$file")

    case "$perm" in
        644|666)
            chmod 640 "$file"
            echo "Fixed FILE : $file ($perm → 640)"
            ;;
    esac
done

echo "---------------------------------"
echo "Permission cleanup completed."
