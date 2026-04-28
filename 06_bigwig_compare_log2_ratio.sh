#!/usr/bin/env bash

# 06_bigwig_compare_log2_ratio.sh
#
# Generate a log2 ratio BigWig track from two input BigWig files using deepTools bigwigCompare.
#
# Example use:
# - Compare normalized ChIP-seq signals between two conditions.
# - Compare histone mark/H3-normalized signals between treatment and control.
# - Compare HU versus G1, mutant versus WT, or other paired conditions.
#
# Notes:
# - BIGWIG_1 is used as the numerator.
# - BIGWIG_2 is used as the denominator.
# - The output represents log2(BIGWIG_1 / BIGWIG_2).
# - Replace the placeholder filenames below with the appropriate input and output filenames.
#
# Required software:
# - deepTools

set -euo pipefail

# User-defined variables
THREADS=128
BIN_SIZE=25

BIGWIG_1="condition_1_normalized_signal.bw"
BIGWIG_2="condition_2_normalized_signal.bw"
OUTPUT="condition_1_over_condition_2_log2ratio.bw"

# Generate log2 ratio BigWig track
bigwigCompare \
  -b1 "${BIGWIG_1}" \
  -b2 "${BIGWIG_2}" \
  --operation log2 \
  --binSize "${BIN_SIZE}" \
  -p "${THREADS}" \
  -o "${OUTPUT}"
