#!/bin/bash

if [ -d "$1" ]; then
    echo "folder"
else
    echo "not a folder: \"$1\""
    exit 1
fi

echo "logs in $1:"
for f in "$1"/*.log; do
    if [ -f "$f" ]; then
        echo "  $f"
    else
        echo "  (none)"
    fi
done
