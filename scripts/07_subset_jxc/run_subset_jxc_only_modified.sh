#!/bin/bash

# we need to remove any overlapping events per my paper
# use the rbp-maps environment, but use the modified script since my original script just averaged two reps (this one has three reps)

# ./subset_jxc_only_modified.py \
# -i inputs/SE.MATS.JunctionCountOnly.pos.txt \
# -o outputs/SE.MATS.JunctionCountOnly.pos.nr.txt \
# -e se 

# ./subset_jxc_only_modified.py \
# -i inputs/SE.MATS.JunctionCountOnly.neg.txt \
# -o outputs/SE.MATS.JunctionCountOnly.neg.nr.txt \
# -e se

./subset_jxc_only_modified.py \
-i inputs/A3SS.MATS.JunctionCountOnly.pos.txt \
-o outputs/A3SS.MATS.JunctionCountOnly.pos.nr.txt \
-e a3ss

./subset_jxc_only_modified.py \
-i inputs/A3SS.MATS.JunctionCountOnly.neg.txt \
-o outputs/A3SS.MATS.JunctionCountOnly.neg.nr.txt \
-e a3ss

./subset_jxc_only_modified.py \
-i inputs/A5SS.MATS.JunctionCountOnly.pos.txt \
-o outputs/A5SS.MATS.JunctionCountOnly.pos.nr.txt \
-e a5ss

./subset_jxc_only_modified.py \
-i inputs/A5SS.MATS.JunctionCountOnly.neg.txt \
-o outputs/A5SS.MATS.JunctionCountOnly.neg.nr.txt \
-e a5ss

./subset_jxc_only_modified.py \
-i inputs/RI.MATS.JunctionCountOnly.pos.txt \
-o outputs/RI.MATS.JunctionCountOnly.pos.nr.txt \
-e ri

./subset_jxc_only_modified.py \
-i inputs/RI.MATS.JunctionCountOnly.neg.txt \
-o outputs/RI.MATS.JunctionCountOnly.neg.nr.txt \
-e ri

./subset_jxc_only_modified.py \
-i inputs/MXE.MATS.JunctionCountOnly.pos.txt \
-o outputs/MXE.MATS.JunctionCountOnly.pos.nr.txt \
-e mxe

./subset_jxc_only_modified.py \
-i inputs/MXE.MATS.JunctionCountOnly.neg.txt \
-o outputs/MXE.MATS.JunctionCountOnly.neg.nr.txt \
-e mxe
