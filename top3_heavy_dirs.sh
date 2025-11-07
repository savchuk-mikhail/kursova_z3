<<<<<<< HEAD
<<<<<<< HEAD
#!/bin/bash
=======
!/bin/bash
>>>>>>> ece439a (Add script to display top 3 heaviest directories)
=======
#!/bin/bash
>>>>>>> db912d3 (Add top3_heavy_dirs.sh script)

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "Пошук найважчих директорій у: $SCRIPT_DIR"
echo "----------------------------------------"

du -sh "$SCRIPT_DIR"/*/ 2>/dev/null | sort -h | tail -n 3 | while read size dir; do
    dirname=$(basename "$dir")
    echo "$size  $dirname"
done
<<<<<<< HEAD

=======
>>>>>>> ece439a (Add script to display top 3 heaviest directories)
