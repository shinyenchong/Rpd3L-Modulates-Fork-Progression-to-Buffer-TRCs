#!/bin/bash

# 01_bowtie2_mapping.sh
#
# Map paired-end FASTQ reads to the S288C reference genome using Bowtie2.
#
# Notes:
# - Local server paths and user-specific information have been replaced with generic paths.
# - Replace the INDEX, R1, R2, and OUTDIR variables with paths appropriate for your system.
#
# Parameters:
# -u: number of reads to align
# -p: number of CPU threads

set -euo pipefail

# User-defined variables
INDEX="/path/to/reference_genome/bowtie/S288C_bt_idx/S288C_bt_idx"
R1="F1_S1_R1_001.fastq"
R2="F1_S1_R2_001.fastq"
OUTDIR="./SAMFILE"
SAMPLE="F1"
N_READS=5000000
THREADS=128

# Create output directory if it does not exist
mkdir -p "${OUTDIR}"

# Run Bowtie2 mapping
bowtie2 \
  -x "${INDEX}" \
  -1 "${R1}" \
  -2 "${R2}" \
  -S "${OUTDIR}/${SAMPLE}.sam" \
  -u "${N_READS}" \
  -p "${THREADS}"
