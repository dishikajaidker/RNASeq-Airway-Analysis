#!/bin/bash

mkdir -p ../results/qc/trimmed_fastqc

fastqc ../data/trimmed_data/*paired.fq.gz \
-o ../results/qc/trimmed_fastqc \
-t 4