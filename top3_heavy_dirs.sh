#!/bin/bash

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "Пошук найважчих директорій у: $SCRIPT_DIR"
echo "----------------------------------------"

du -sh "$SCRIPT_DIR"/*/ 2>/dev/null | sort -h | tail -n 3 | while read size dir; do
    dirname=$(basename "$dir")
    echo "$size  $dirname"
done

