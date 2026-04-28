#!/usr/bin/env bash

# 09_bigwig_summary_pca_correlation.sh
#
# Perform genome-wide BigWig signal summarization, correlation analysis, and PCA
# using deepTools.
#
# Example use:
# - Summarize normalized BigWig signals across genome-wide bins.
# - Generate sample-to-sample correlation heatmaps.
# - Generate PCA plots to compare ChIP-seq or histone-mark signal profiles.
#
# Notes:
# - Local server paths and sample-specific file names have been replaced with generic placeholders.
# - Replace BIGWIG_FILES with the BigWig files used in your analysis.
# - The .npz output from multiBigwigSummary is used as input for plotCorrelation and plotPCA.
#
# Required software:
# - deepTools

set -euo pipefail

# User-defined variables
THREADS=30
BIN_SIZE=500

# Output files
SUMMARY_OUT="bigwig_bins_summary.npz"
RAW_COUNTS_OUT="bigwig_bins_summary.tab"
CORRELATION_HEATMAP_OUT="bigwig_signal_correlation_heatmap.pdf"
PCA_OUT="bigwig_signal_PCA.pdf"

# BigWig files
BIGWIG_FILES=(
  "sample_1.RPGC.bw"
  "sample_2.RPGC.bw"
  "sample_3.RPGC.bw"
  "sample_4.RPGC.bw"
  "sample_5.RPGC.bw"
  "sample_6.RPGC.bw"
  "sample_7.RPGC.bw"
  "sample_8.RPGC.bw"
)

# Summarize BigWig signals across genome-wide bins
multiBigwigSummary bins \
  --binSize "${BIN_SIZE}" \
  --bwfiles "${BIGWIG_FILES[@]}" \
  -p "${THREADS}" \
  -out "${SUMMARY_OUT}" \
  --outRawCounts "${RAW_COUNTS_OUT}"

# Generate correlation heatmap
plotCorrelation \
  -in "${SUMMARY_OUT}" \
  --corMethod pearson \
  --whatToPlot heatmap \
  -o "${CORRELATION_HEATMAP_OUT}"

# Generate PCA plot
plotPCA \
  -in "${SUMMARY_OUT}" \
  -o "${PCA_OUT}" \
  --transpose
