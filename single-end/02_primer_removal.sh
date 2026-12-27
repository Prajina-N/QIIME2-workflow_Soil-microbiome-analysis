# Remove forward primer using Cutadapt.
# Replace YOUR_FORWARD_PRIMER with the actual primer sequence.

qiime cutadapt trim-single \
  --i-demultiplexed-sequences single-end-demux.qza \
  --p-front YOUR_FORWARD_PRIMER \
  --o-trimmed-sequences single-end-trimmed-demux.qza
