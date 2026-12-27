# DADA2 denoising and ASV inference for single-end reads
## Trimming and truncation parameters should be adjusted based on the sequencing quality profile observed in the .qzv file from 01_import.sh.

qiime dada2 denoise-single \
  --i-demultiplexed-seqs single-end-trimmed-demux.qza \
  --p-trunc-len PLACEHOLDER_TRUNCATION_LENGTH \
  --o-table single-end-table.qza \
  --o-representative-sequences single-end-rep-seqs.qza \
  --o-denoising-stats single-end-denoising-stats.qza \
  --o-base-transition-stats single-end-base-transition-stats.qza

# Visualize the DADA2 output files.

## Inspect denoising statistics to evaluate read retention throughout the DADA2 pipeline.

## Inspect representative sequences to verify that primer and adapter sequences have been appropriately removed.

## Inspect the feature table to review sample sequencing depth and determine an appropriate sampling depth for downstream diversity analysis.

## Inspect base transition stats to examine nucleotide transition error rates across quality scores to assess how well DADA2 models sequencing errors.

### Sampling depth will be evaluated more formally during the alpha rarefaction step.

# Visualize denoising statistics
qiime metadata tabulate \
  --m-input-file single-end-denoising-stats.qza \
  --o-visualization single-end-denoising-stats.qzv

# Summarize feature table
qiime feature-table summarize \
  --i-table single-end-table.qza \
  --m-sample-metadata-file your-metadata.tsv \
  --o-visualization single-end-table.qzv

# Visualize representative sequences
qiime feature-table tabulate-seqs \
  --i-data single-end-rep-seqs.qza \
  --o-visualization single-end-rep-seqs.qzv

# Visualize base transition statistics
qiime dada2 plot-base-transitions \
  --i-base-transition-stats single-end-base-transition-stats.qza \
  --o-visualization single-end-base-transition-stats.qzv

## Follow 04_phylogeny_tree.sh from paired-end folder for downstream analysis.
