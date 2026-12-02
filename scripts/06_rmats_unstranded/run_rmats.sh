#!/bin/bash

### module load rmats/3.2.5

rmats \
-b1 inputs/KB5-CAGATC_S5_L001_R1_001.fastqTr.sorted.STARUnmapped.out.sorted.STARAligned.out.sorted.bam,inputs/KB6-CTTGTA_S6_L001_R1_001.fastqTr.sorted.STARUnmapped.out.sorted.STARAligned.out.sorted.bam,inputs/KB7-AGTCAA_S7_L001_R1_001.fastqTr.sorted.STARUnmapped.out.sorted.STARAligned.out.sorted.bam \
-b2 inputs/KB1-CGATGT_S1_L001_R1_001.fastqTr.sorted.STARUnmapped.out.sorted.STARAligned.out.sorted.bam,inputs/KB2-TGACCA_S2_L001_R1_001.fastqTr.sorted.STARUnmapped.out.sorted.STARAligned.out.sorted.bam,inputs/KB4-GCCAAT_S4_L001_R1_001.fastqTr.sorted.STARUnmapped.out.sorted.STARAligned.out.sorted.bam \
-o outputs/ \
-t paired \
-len 76 \
-gtf /projects/ps-yeolab3/bay001/annotations/mm10/gencode_vM15/gencode.vM15.annotation.gtf \
-libType fr-unstranded
