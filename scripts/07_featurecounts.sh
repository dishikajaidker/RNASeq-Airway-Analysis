#!/bin/bash

mkdir -p ../results/bam

for sample in SRR1039508 SRR1039509 SRR1039512 SRR1039513 SRR1039516 SRR1039517 SRR1039520 SRR1039521
do

hisat2 -p 4 \
-x ../reference/genome \
-1 ../data/trimmed_data/${sample}_1_paired.fq.gz \
-2 ../data/trimmed_data/${sample}_2_paired.fq.gz \
| samtools sort \
-o ../results/bam/${sample}.bam

samtools index ../results/bam/${sample}.bam

done