# Zmat3 Is a Key Splicing Regulator in the p53 Tumor Suppression Program

Code for the RNA-seq alternative splicing analysis, RNA-seq density tracks and eCLIP splicing maps in:

> Bieging-Rolett KT, Kaiser AM, Morgens DW, Boutelle AM, Seoane JA, Van Nostrand EL, Zhu C, Houlihan SL, Mello SS, Yee BA, McClendon J, Pierce SE, Winters IP, Wang M, Connolly AJ, Lowe SW, Curtis C, Yeo GW, Winslow MM, Bassik MC, Attardi LD. *Molecular Cell* 2020;80(3):452-469.e9. https://doi.org/10.1016/j.molcel.2020.10.022

Data: GEO [GSE145430](https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE145430) (RNA-seq) and [GSE145555](https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE145555) (eCLIP). The paper's Key Resources Table prints the eCLIP accession as GSE14555, which is a typo.

## Contents

RNA-seq processing (E1A;Hras^G12V^;Cas9 MEFs, sgZmat3 KB5/KB6/KB7 vs sgNC KB1/KB2/KB4, paired-end):

| File | Description | Feeds |
|---|---|---|
| `scripts/Zmat3_rnaseq/RNASEQ_Zmat3_rnaseq_INPUT.yaml` | Input manifest for the Yeo lab CWL RNA-seq pipeline (0.0.2, `wf_rnaseqscatter_pe`): cutadapt trimming, STAR removal of RepBase 18.05 repeat reads, STAR mapping to mm10 (GENCODE vM15 sjdb index). Produces the BAMs used by every step below. | upstream of all |
| `scripts/06_rmats_unstranded/run_rmats.sh` | rMATS 3.2.5, sgZmat3 (b1) vs sgNC (b2), paired, read length 76, GENCODE vM15, `-libType fr-unstranded`. | Fig 6I, Table S6 |
| `notebooks/07_subset_jxc/subset_significant_events.ipynb` | Keeps JunctionCountOnly events with P <= 0.05, FDR <= 0.1 and abs(IncLevelDifference) >= 0.05, split by direction (pos/neg) for SE, A3SS, A5SS, RI, MXE. Gives 791 events. | Fig 6I, Table S6 |
| `scripts/07_subset_jxc/subset_jxc_only_modified.py`, `scripts/07_subset_jxc/run_subset_jxc_only_modified.sh` | Removes overlapping events: merges overlapping junction regions and keeps the event with the highest mean inclusion junction count across all six samples. Output `*.nr.txt`: 719 events (SE 300+167, A3SS 37+19, A5SS 37+22, RI 33+33, MXE 35+36). The SE commands are commented out in the shell script; the SE `.nr` files were made earlier (2019-03-02) with the same commands. | Fig 6I (719 events), Table S6 |
| `scripts/09_featurecounts/run_featureCounts.sh` | featureCounts 1.5.3, GENCODE vM15, paired, unstranded (`-s 0`). Counts were sent to the collaborators. The DESeq2 file on GEO did not come from these counts; the co-authors ran DESeq2 on Galaxy. | Methods (featureCounts, vM15) |
| `notebooks/05_makebigwigfiles_unstranded/bam_to_bigwig_unstranded.ipynb` | Unstranded RPM-normalized bigWigs (bedtools `genomeCoverageBed -split -du`, `bedSort`, `bedGraphToBigWig`). | RNA-seq tracks, Fig 7A (and S7) (probable) |
| `scripts/05_trackhubs_unstranded/run_maketrackhubs.sh` | UCSC track hub (`20190424-kathryn-zmat3`, mm10) of the unstranded bigWigs. | RNA-seq tracks, Fig 7A (probable) |

eCLIP splicing maps:

| File | Description | Feeds |
|---|---|---|
| `scripts/14_rbp-maps_with_controls/subset_jxc_only_modified.py`, `scripts/14_rbp-maps_with_controls/run_subset_jxc_erics_controls.sh` | Same overlap-removal script, extended to read the background exon sets supplied by E. Van Nostrand (`manifest.txt.*_20190309`). | Fig S6E |
| `scripts/14_rbp-maps_with_controls/run_density_maps.sh` | rbp-maps `plot_map` (0.1.4, locally modified for more background sets) for each ZMAT3 eCLIP IP (WT1-3, KO) over its input, on the 719-event SE `pos.nr`/`neg.nr` sets plus the background sets, permutation test. | Fig S6E (splicing map) (probable) |

## Tools

As stated in the paper: cutadapt 1.14.0, STAR 2.4.0i, RepBase 18.05, mm10, bedtools 2.26.0, rMATS 3.2.5, featureCounts 1.5.3, GENCODE vM15. The code agrees: `module load rmats/3.2.5` in `run_rmats.sh`, featureCounts v1.5.3 in the `counts.txt` header, STAR index `star_2_4_0i_gencode15_sjdb`. rbp-maps 0.1.4 (modified copy; the modified source is not in the project).

## Co-author analyses (not included)

The eCLIP analyses were done by E. L. Van Nostrand. His code is not part of this repository. The paths below are under
`eric_van_nostrand/`, which in the TSCC working copy of this repository links to his original files.

| Analysis | Code (E. L. Van Nostrand) |
|---|---|
| eCLIP processing and peak calling | Not found. Peak annotation: `eric_van_nostrand/clip/CLIPseq_analysis/scripts/run_peakannotation_bedlist.pl`, `eric_van_nostrand/clip/CLIPseq_analysis/scripts/PIPELINE_EricVersion/annotate_peaks_bedformat_wproxdistal_lncRNA.pl` (edited again in 2022). |
| Meta-exon maps (Fig 6F-H) | `eric_van_nostrand/clip/CLIPseq_analysis/element_saturation/saturation_by_transcript/Attardi_makemetagenes.sh`, `Attardi_makemetagenes.ko.sh`, `Attardi_intboot.sh` and the Perl scripts they call in the same folder. No plotting script found. |
| Background exon sets for the splicing maps (Fig S6E) | `eric_van_nostrand/scripts/RNAseq_processing/calculate_psi_for_gencode_exons_basicmanifest.pl`, upstream `process_bamfi_list.pl`, `count_intron_junction_reads.pl`, `make_constitutive_and_retained_intron_list.pl` and the junction-count jobs `sh_files/jxn_count_KB*.sh`. |
| SMG1 exon overlap (Fig 7F) | `eric_van_nostrand/clip/CLIPseq_analysis/Collaborations/Attardi/smg1_analysis/*.pl` |
| Table S4 | Not found. |
| Other | Peak / rMATS overlap `eric_van_nostrand/clip/CLIPseq_analysis/scripts/overlap_peakbed_with_rmatsoutput.pl`; motif jobs `eric_van_nostrand/clip/CLIPseq_analysis/motif_analysis/single_nucleotide/0044_IP-*.motifs.sh`. |

Also not included: differential expression with DESeq2 on Galaxy (Fig 6C, Table S5, GEO GSE145430 processed file) and Enrichr, run by co-authors; CRISPR/shRNA screens and DepMap analyses.

## Notes

- Notebooks use the `python3-essential` kernel (Python 3.6.7). `subset_jxc_only_modified.py` runs in the rbp-maps environment.
- Notebook outputs were cleared.
- Paths refer to the original storage on the UCSD TSCC cluster (`/home/bay001/...`, `/projects/...`). BAMs, bigWigs, rMATS tables and annotations are not included.
- Paper says differential events are dPSI > 0.05 and P < 0.05. The code also requires FDR <= 0.1 and then removes overlapping events; the 719 events in the paper are the count after both steps.
- Paper says bigWigs were made with `makebigwigfiles`. The unstranded tracks here were made by the notebook, which runs the same bedtools steps; an earlier stranded `makebigwigfiles` run (`03_makebigwigfiles_redux`) was superseded.
- "Probable": the Fig 7A tracks and Fig S6E map are the last versions of those analyses, made from the same data, but they could not be checked against the final figure files.

## License

See `LICENSE` (UC Regents, non-commercial academic use).
