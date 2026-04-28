#!/usr/bin/env bash

# 04_index_bam.sh
#
# Index sorted BAM files using SAMtools.
#
# Notes:
# - This script processes all *_sort.bam files in the input directory.
# - BAM index files (.bai) and log files will be saved in the same directory.
# - Adjust THREADS according to the available computing resources.
#
# Required software:
# - SAMtools

set -euo pipefail

# User-defined variables
THREADS=30
BAM_DIR="./SORTED"

# Move to the BAM directory
cd "${BAM_DIR}"

# Index each sorted BAM file
for bam in *_sort.bam; do
  if [[ ! -e "${bam}" ]]; then
    echo "No *_sort.bam files were found in ${BAM_DIR}/."
    exit 1
  fi

  log="${bam}.samtools_index.log"

  echo "[$(date '+%F %T')] Starting indexing: ${bam}"

  samtools index \
    -@ "${THREADS}" \
    "${bam}" \
    > "${log}" 2>&1

  echo "[$(date '+%F %T')] Finished indexing: ${bam}.bai"
done

echo "All BAM indexing steps are complete. Index files are in ${BAM_DIR}/"
