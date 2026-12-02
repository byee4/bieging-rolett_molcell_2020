#!/bin/bash

featureCounts \
 -a inputs/gencode.vM15.annotation.gtf \
 -o outputs/counts.txt \
 -s 0 \
 -p \
 -T 8 \
 inputs/*.bam
