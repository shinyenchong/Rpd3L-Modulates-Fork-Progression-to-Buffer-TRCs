#!/usr/bin/env bash

# 05_bam_to_bigwig_RPGC_normalization.sh
#
# Generate RPGC-normalized BigWig files from BAM files using deepTools bamCoverage.
#
# Notes:
# - This script processes BAM files matching the pattern defined by BAM_PATTERN.
# - By default, all BAM files in BAM_DIR are processed.
# - This script can be used for ChIP-seq samples, input controls, histone marks,
#   total H3 samples, or other sequencing tracks that require RPGC normalization.
# - Output files are saved as RPGC-normalized BigWig files with the suffix ".RPGC.bw".
# - Adjust THREADS, EFFECTIVE_GENOME_SIZE, BIN_SIZE, and BAM_PATTERN according to the dataset.
#
# Required software:
# - deepTools

set -euo pipefail

# User-defined variables
THREADS=128
EFFECTIVE_GENOME_SIZE=12157105
BIN_SIZE=25
BAM_DIR="./SORTED"
BAM_PATTERN="*.bam"

# Move to the BAM directory
cd "${BAM_DIR}"

# Generate RPGC-normalized BigWig files
for bam in ${BAM_PATTERN}; do
  if [[ ! -e "${bam}" ]]; then
    echo "No BAM files matching pattern '${BAM_PATTERN}' were found in ${BAM_DIR}/."
    exit 1
  fi

  base="${bam%.bam}"
  out="${base}.RPGC.bw"

  echo "[$(date '+%F %T')] Starting RPGC normalization: ${bam} -> ${out}"

  bamCoverage \
    -b "${bam}" \
    -o "${out}" \
    --normalizeUsing RPGC \
    --effectiveGenomeSize "${EFFECTIVE_GENOME_SIZE}" \
    --binSize "${BIN_SIZE}" \
    --ignoreDuplicates \
    -p "${THREADS}"

  echo "[$(date '+%F %T')] Finished RPGC normalization: ${out}"
done

echo "All matching BAM files have been converted to RPGC-normalized BigWig files."
