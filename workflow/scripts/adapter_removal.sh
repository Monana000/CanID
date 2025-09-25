#!/bin/bash

IN=$1
LIBRARY=$2

# Find all fastq/fq files related to this library
FILES=$(find "$IN" -type f \( -name "*${LIBRARY}*.fastq*" -o -name "*${LIBRARY}*.fq*" \) | sort)
NUM_FILES=$(echo "$FILES" | wc -l)

if [ "$NUM_FILES" -eq 1 ]; then
    # Single-end mode, added the quality max 60 line in one specific run to accommodate some samples
    READ=$(echo "$FILES" | sed -n '1p')
    echo "Running AdapterRemoval in SINGLE-END mode for $LIBRARY"
    AdapterRemoval --file1 "$READ" \
                   --trimns --trimqualities --gzip \
                   --qualitymax 60 \
                   --basename results/adrm/${LIBRARY}
else
    echo "Error: This version of the script only supports single-end reads. For the original version (paired-end), check Lachie's github page."
    exit 1
fi

