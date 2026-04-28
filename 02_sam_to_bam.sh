#!/usr/bin/env bash

# 02_sam_to_bam.sh
#
# Convert Bowtie2-generated SAM files to BAM files using SAMtools.
#
# Notes:
# - Input SAM files are expected in the SAMFILE directory.
# - Output BAM files and log files will be saved in the mapped directory.
# - Adjust THREADS according to the available computing resources.
#
# Required software:
# - SAMtools

set -euo pipefail

# User-defined variables
THREADS=30
INDIR="./SAMFILE"
OUTDIR="./mapped"

# Create output directory if it does not exist
mkdir -p "${OUTDIR}"

# Convert each SAM file to BAM format
for sam in "${INDIR}"/*.sam; do
  if [[ ! -e "${sam}" ]]; then
    echo "No .sam files were found in ${INDIR}/."
    exit 1
  fi

  # Get file name without path and remove the .sam extension
  filename="$(basename "${sam}")"
  base="${filename%.sam}"

  bam_out="${OUTDIR}/${base}_mapped.bam"
  log="${OUTDIR}/${base}_samtools_view.log"

  echo "[$(date '+%F %T')] Starting conversion: ${sam} -> ${bam_out}"

  samtools view \
    -@ "${THREADS}" \
    -bh "${sam}" \
    -o "${bam_out}" \
    > "${log}" 2>&1

  echo "[$(date '+%F %T')] Finished conversion: ${bam_out}"
done

echo "All SAM to BAM conversions are complete. Output files are in ${OUTDIR}/"
