#!/bin/bash

# MultiQC report for raw FastQC

mkdir -p ../results/qc/raw_multiqc

multiqc ../results/qc/raw_fastqc \
-o ../results/qc/raw_multiqc