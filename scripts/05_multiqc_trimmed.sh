#!/bin/bash

mkdir -p ../results/qc/trimmed_multiqc

multiqc ../results/qc/trimmed_fastqc \
-o ../results/qc/trimmed_multiqc