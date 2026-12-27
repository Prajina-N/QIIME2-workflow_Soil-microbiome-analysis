
# Extract downloaded sequencing data (if provided as a ZIP archive)
unzip -q YourRawFile.zip

# Import single-end FASTQ sequences into QIIME 2
## Before importing, create a single-end manifest file.
## Refer to: QIIME2-workflow_Soil-microbiome-analysis/manifests

qiime tools import \
  --type 'SampleData[SequencesWithQuality]' \
  --input-path manifests/single-end-manifest.txt \
  --output-path single-end-demux.qza \
  --input-format SingleEndFastqManifestPhred33V2

# View imported data and inspect sequencing quality scores
qiime demux summarize \
  --i-data single-end-demux.qza \
  --o-visualization single-end-demux.qzv
