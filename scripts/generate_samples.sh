#!/usr/bin/env bash
set -euo pipefail

OUT_DIR="samples"
mkdir -p "$OUT_DIR"

for i in 1 2 3; do
  echo "Sample document $i" > "$OUT_DIR/doc_$i.txt"
  echo "Generated on $(date)" >> "$OUT_DIR/doc_$i.txt"
done

count=$(find "$OUT_DIR" -type f | wc -l)
echo "Created $count files in $OUT_DIR/"
