#!/bin/bash

# Trimming reads using Trimmomatic

mkdir -p ../data/trimmed_data

for sample in SRR1039508 SRR1039509 SRR1039512 SRR1039513 SRR1039516 SRR1039517 SRR1039520 SRR1039521
do

trimmomatic PE -threads 4 \
../data/raw_data/${sample}_1.fastq.gz \
../data/raw_data/${sample}_2.fastq.gz \
../data/trimmed_data/${sample}_1_paired.fq.gz \
../data/trimmed_data/${sample}_1_unpaired.fq.gz \
../data/trimmed_data/${sample}_2_paired.fq.gz \
../data/trimmed_data/${sample}_2_unpaired.fq.gz \
SLIDINGWINDOW:4:20 MINLEN:36

done