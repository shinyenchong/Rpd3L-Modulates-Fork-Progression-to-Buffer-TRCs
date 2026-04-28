#!/usr/bin/env bash

# 07_compute_matrix_scale_regions.sh
#
# Generate a scaled-region matrix from RPGC-normalized BigWig files using deepTools computeMatrix.
#
# Example use:
# - Compute signal matrices across selected gene groups.
# - Compare normalized ChIP-seq or histone-mark signals across strains and conditions.
#
# Notes:
# - Local server paths and sample-specific file names have been replaced with generic placeholders.
# - Replace the BED files and BigWig files below with the files used in your analysis.
# - The output matrix can be used for downstream visualization with deepTools plotHeatmap or plotProfile.
#
# Required software:
# - deepTools

set -euo pipefail

# User-defined variables
THREADS=128
UPSTREAM=500
DOWNSTREAM=500

# Region BED files
TOP_GENE_BED="/path/to/top_ranked_genes.bed"
BOTTOM_GENE_BED="/path/to/bottom_ranked_genes.bed"

# Output matrix file
MATRIX_OUT="top_bottom_gene_sets_RPGC_matrix.gz"

# RPGC-normalized BigWig files
BIGWIG_FILES=(
  "sample_1.RPGC.bw"
  "sample_2.RPGC.bw"
  "sample_3.RPGC.bw"
  "sample_4.RPGC.bw"
)

# Generate scaled-region matrix
computeMatrix scale-regions \
  -R "${TOP_GENE_BED}" "${BOTTOM_GENE_BED}" \
  -S "${BIGWIG_FILES[@]}" \
  -b "${UPSTREAM}" \
  -a "${DOWNSTREAM}" \
  --missingDataAsZero \
  --skipZeros \
  --smartLabels \
  -p "${THREADS}" \
  -o "${MATRIX_OUT}"
