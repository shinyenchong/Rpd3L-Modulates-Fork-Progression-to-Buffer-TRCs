#!/usr/bin/env bash

# 08_multibigwig_summary_gene_signal.sh
#
# Calculate average BigWig signal over defined genomic regions using deepTools multiBigwigSummary.
#
# Example use:
# - Quantify normalized ChIP-seq or histone-mark signals over selected gene sets.
# - Calculate average signal per gene or genomic region from BigWig files.
#
# Notes:
# - Local server paths and sample-specific file names have been replaced with generic placeholders.
# - Replace REGION_BED and BIGWIG_FILES with the BED file and BigWig files used in your analysis.
# - The .npz output can be used for downstream deepTools analysis.
# - The .tsv output contains raw summary values for each region and can be used for statistical analysis or plotting.
#
# Required software:
# - deepTools

set -euo pipefail

# User-defined variables
THREADS=30

# BED file containing genes or genomic regions of interest
REGION_BED="/path/to/selected_genes_or_regions.bed"

# Output files
NPZ_OUT="selected_regions_bigwig_summary.npz"
RAW_COUNTS_OUT="selected_regions_bigwig_summary.tsv"

# BigWig files
BIGWIG_FILES=(
  "sample_1_normalized_signal.bw"
  "sample_2_normalized_signal.bw"
  "sample_3_normalized_signal.bw"
  "sample_4_normalized_signal.bw"
  "sample_5_normalized_signal.bw"
  "sample_6_normalized_signal.bw"
  "sample_7_normalized_signal.bw"
  "sample_8_normalized_signal.bw"
)

# Calculate average BigWig signal over BED-defined regions
multiBigwigSummary BED-file \
  --bwfiles "${BIGWIG_FILES[@]}" \
  --BED "${REGION_BED}" \
  -p "${THREADS}" \
  -out "${NPZ_OUT}" \
  --outRawCounts "${RAW_COUNTS_OUT}"
