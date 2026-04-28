#!/usr/bin/env bash

# 03_sort_bam.sh
#
# Sort BAM files using SAMtools.
#
# Notes:
# - This script processes all .bam files in the input directory.
# - Sorted BAM files and log files will be saved in the output directory.
# - Adjust THREADS according to the available computing resources.
#
# Required software:
# - SAMtools

set -euo pipefail

# User-defined variables
THREADS=128
INDIR="./mapped"
OUTDIR="./SORTED"

# Create output directory if it does not exist
mkdir -p "${OUTDIR}"

# Sort each BAM file
for bam in "${INDIR}"/*.bam; do
  if [[ ! -e "${bam}" ]]; then
    echo "No .bam files were found in ${INDIR}/."
    exit 1
  fi

  # Get file name without path and remove the .bam extension
  filename="$(basename "${bam}")"
  base="${filename%.bam}"

  sorted_out="${OUTDIR}/${base}_sort.bam"
  log="${OUTDIR}/${base}_samtools_sort.log"

  echo "[$(date '+%F %T')] Starting sorting: ${bam} -> ${sorted_out}"

  samtools sort \
    -@ "${THREADS}" \
    -o "${sorted_out}" \
    "${bam}" \
    > "${log}" 2>&1

  echo "[$(date '+%F %T')] Finished sorting: ${sorted_out}"
done

echo "All BAM sorting steps are complete. Output files are in ${OUTDIR}/"
