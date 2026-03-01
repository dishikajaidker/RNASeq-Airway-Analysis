#!/bin/bash

# FastQC analysis on raw reads

mkdir -p ../results/qc/raw_fastqc

fastqc ../data/raw_data/*.fastq.gz \
-o ../results/qc/raw_fastqc \
-t 4