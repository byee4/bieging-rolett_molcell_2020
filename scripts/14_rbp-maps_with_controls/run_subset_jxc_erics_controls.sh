#!/bin/bash

./subset_jxc_only_modified.py \
-i inputs/manifest.txt.aSEcenter_0.1_20190309 \
-o inputs/manifest.txt.aSEcenter_0.1_20190309.NR \
-e se \
-f eric

./subset_jxc_only_modified.py \
-i inputs/manifest.txt.nSEall_0.5_20190309 \
-o inputs/manifest.txt.nSEall_0.5_20190309.NR \
-e se \
-f eric

./subset_jxc_only_modified.py \
-i inputs/manifest.txt.nSEcenter_0.5_20190309 \
-o inputs/manifest.txt.nSEcenter_0.5_20190309.NR \
-e se \
-f eric

./subset_jxc_only_modified.py \
-i inputs/manifest.txt.nSEexcl_0.5_20190309 \
-o inputs/manifest.txt.nSEexcl_0.5_20190309.NR \
-e se \
-f eric

./subset_jxc_only_modified.py \
-i inputs/manifest.txt.nSEincl_0.5_20190309 \
-o inputs/manifest.txt.nSEincl_0.5_20190309.NR \
-e se \
-f eric

./subset_jxc_only_modified.py \
-i inputs/manifest.txt.strict_CE_all_20190309 \
-o inputs/manifest.txt.strict_CE_all_20190309.NR \
-e se \
-f eric
