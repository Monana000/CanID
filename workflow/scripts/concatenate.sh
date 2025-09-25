#!/bin/bash

SAMPLE_TABLE=$1
SAMPLE=$2

# Find libraries associated with the given SAMPLE
LIBRARIES=$(awk -v sample="$SAMPLE" '$2 == sample {print $1}' "$SAMPLE_TABLE")

# Define output file
OUT=results/adrm/${SAMPLE}_adrm.fq.gz

# Clean up if previous version exists
[ -f "$OUT" ] && rm "$OUT"

# Concatenate .truncated.gz files (single-end only)
for LIB in $LIBRARIES; do
    cat results/adrm/${LIB}.truncated.gz >> "$OUT"
done

