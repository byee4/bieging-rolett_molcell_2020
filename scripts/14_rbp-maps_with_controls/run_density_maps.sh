#!/bin/bash

### rbp-maps 0.1.4 (modified the code a bit to handle more background samples) ###

plot_map \
 --ipbam inputs/0044_IP-WT1_S1_L004_R1_001.adapterTrim.round2.rmRep.sorted.rmDup.sorted.bam \
 --ip_pos_bw inputs/0044_IP-WT1_S1_L004_R1_001.CombinedID.merged.r2.norm.pos.bw \
 --ip_neg_bw inputs/0044_IP-WT1_S1_L004_R1_001.CombinedID.merged.r2.norm.neg.bw \
 --inputbam inputs/0044_IP-input1_S5_L004_R1_001.adapterTrim.round2.rmRep.sorted.rmDup.sorted.bam \
 --input_pos_bw inputs/0044_IP-input1_S5_L004_R1_001.CombinedID.merged.r2.norm.pos.bw \
 --input_neg_bw inputs/0044_IP-input1_S5_L004_R1_001.CombinedID.merged.r2.norm.neg.bw \
 --event se \
 --output outputs/Zmat3_WT1_input1.svg \
 --annotations \
 inputs/SE.MATS.JunctionCountOnly.pos.nr.txt \
 inputs/SE.MATS.JunctionCountOnly.neg.nr.txt \
 inputs/manifest.txt.aSEcenter_0.1_20190309.NR \
 inputs/manifest.txt.nSEall_0.5_20190309.NR \
 inputs/manifest.txt.nSEexcl_0.5_20190309.NR \
 inputs/manifest.txt.nSEincl_0.5_20190309.NR \
 inputs/manifest.txt.strict_CE_all_20190309.NR \
 inputs/manifest.txt.nSEcenter_0.5_20190309.NR \
 --annotation_type \
 rmats \
 rmats \
 eric \
 eric \
 eric \
 eric \
 eric \
 eric \
 --sigtest permutation \
 --bgnum 3 \
 --testnums 0 1
 
plot_map \
 --ipbam inputs/0044_IP-WT2_S2_L004_R1_001.adapterTrim.round2.rmRep.sorted.rmDup.sorted.bam \
 --ip_pos_bw inputs/0044_IP-WT2_S2_L004_R1_001.CombinedID.merged.r2.norm.pos.bw \
 --ip_neg_bw inputs/0044_IP-WT2_S2_L004_R1_001.CombinedID.merged.r2.norm.neg.bw \
 --inputbam inputs/0044_IP-input2_S6_L004_R1_001.adapterTrim.round2.rmRep.sorted.rmDup.sorted.bam \
 --input_pos_bw inputs/0044_IP-input2_S6_L004_R1_001.CombinedID.merged.r2.norm.pos.bw \
 --input_neg_bw inputs/0044_IP-input2_S6_L004_R1_001.CombinedID.merged.r2.norm.neg.bw \
 --event se \
 --output outputs/Zmat3_WT2_input2.svg \
 --annotations \
 inputs/SE.MATS.JunctionCountOnly.pos.nr.txt \
 inputs/SE.MATS.JunctionCountOnly.neg.nr.txt \
 inputs/manifest.txt.aSEcenter_0.1_20190309.NR \
 inputs/manifest.txt.nSEall_0.5_20190309.NR \
 inputs/manifest.txt.nSEexcl_0.5_20190309.NR \
 inputs/manifest.txt.nSEincl_0.5_20190309.NR \
 inputs/manifest.txt.strict_CE_all_20190309.NR \
 inputs/manifest.txt.nSEcenter_0.5_20190309.NR \
 --annotation_type \
 rmats \
 rmats \
 eric \
 eric \
 eric \
 eric \
 eric \
 eric \
 --sigtest permutation \
 --bgnum 3 \
 --testnums 0 1
 
plot_map \
 --ipbam inputs/0044_IP-WT3_S3_L004_R1_001.adapterTrim.round2.rmRep.sorted.rmDup.sorted.bam \
 --ip_pos_bw inputs/0044_IP-WT3_S3_L004_R1_001.CombinedID.merged.r2.norm.pos.bw \
 --ip_neg_bw inputs/0044_IP-WT3_S3_L004_R1_001.CombinedID.merged.r2.norm.neg.bw \
 --inputbam inputs/0044_IP-input3_S7_L004_R1_001.adapterTrim.round2.rmRep.sorted.rmDup.sorted.bam \
 --input_pos_bw inputs/0044_IP-input3_S7_L004_R1_001.CombinedID.merged.r2.norm.pos.bw \
 --input_neg_bw inputs/0044_IP-input3_S7_L004_R1_001.CombinedID.merged.r2.norm.neg.bw \
 --event se \
 --output outputs/Zmat3_WT3_input3.svg \
 --annotations \
 inputs/SE.MATS.JunctionCountOnly.pos.nr.txt \
 inputs/SE.MATS.JunctionCountOnly.neg.nr.txt \
 inputs/manifest.txt.aSEcenter_0.1_20190309.NR \
 inputs/manifest.txt.nSEall_0.5_20190309.NR \
 inputs/manifest.txt.nSEexcl_0.5_20190309.NR \
 inputs/manifest.txt.nSEincl_0.5_20190309.NR \
 inputs/manifest.txt.strict_CE_all_20190309.NR \
 inputs/manifest.txt.nSEcenter_0.5_20190309.NR \
 --annotation_type \
 rmats \
 rmats \
 eric \
 eric \
 eric \
 eric \
 eric \
 eric \
 --sigtest permutation \
 --bgnum 3 \
 --testnums 0 1
 
plot_map \
 --ipbam inputs/0044_IP-KO_S4_L004_R1_001.adapterTrim.round2.rmRep.sorted.rmDup.sorted.bam \
 --ip_pos_bw inputs/0044_IP-KO_S4_L004_R1_001.CombinedID.merged.r2.norm.pos.bw \
 --ip_neg_bw inputs/0044_IP-KO_S4_L004_R1_001.CombinedID.merged.r2.norm.neg.bw \
 --inputbam inputs/0044_IP-input4_S8_L004_R1_001.adapterTrim.round2.rmRep.sorted.rmDup.sorted.bam \
 --input_pos_bw inputs/0044_IP-input4_S8_L004_R1_001.CombinedID.merged.r2.norm.pos.bw \
 --input_neg_bw inputs/0044_IP-input4_S8_L004_R1_001.CombinedID.merged.r2.norm.neg.bw \
 --event se \
 --output outputs/Zmat3_KO_input4.svg \
 --annotations \
 inputs/SE.MATS.JunctionCountOnly.pos.nr.txt \
 inputs/SE.MATS.JunctionCountOnly.neg.nr.txt \
 inputs/manifest.txt.aSEcenter_0.1_20190309.NR \
 inputs/manifest.txt.nSEall_0.5_20190309.NR \
 inputs/manifest.txt.nSEexcl_0.5_20190309.NR \
 inputs/manifest.txt.nSEincl_0.5_20190309.NR \
 inputs/manifest.txt.strict_CE_all_20190309.NR \
 inputs/manifest.txt.nSEcenter_0.5_20190309.NR \
 --annotation_type \
 rmats \
 rmats \
 eric \
 eric \
 eric \
 eric \
 eric \
 eric \
 --sigtest permutation \
 --bgnum 3 \
 --testnums 0 1
