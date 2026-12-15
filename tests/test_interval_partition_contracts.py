"""Partition homogeneous overlapping interval clusters at their endpoints."""

import importlib.util
import tempfile
from pathlib import Path

import pandas as pd
import pytest
from pandas.testing import assert_frame_equal


@pytest.fixture(params=["07_subset_jxc", "14_rbp-maps_with_controls"])
def api(request):
    source = (
        Path(__file__).resolve().parents[1]
        / "scripts"
        / request.param
        / "subset_jxc_only_modified.py"
    )
    spec = importlib.util.spec_from_file_location("interval_partition_api", source)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


@pytest.mark.parametrize(
    "intervals,expected",
    [
        ([(10, 20)], [(10, 20)]),
        ([(0, 10), (5, 15)], [(0, 5), (5, 10), (10, 15)]),
        ([(0, 20), (5, 10), (8, 15)], [(0, 5), (5, 8), (8, 10), (10, 15), (15, 20)]),
        ([(5, 15), (0, 10), (0, 10)], [(0, 5), (5, 10), (10, 15)]),
    ],
)
@pytest.mark.parametrize("strand", ["+", "-"])
def test_partition_preserves_cluster_span_and_unique_endpoints(
    api, tmp_path, monkeypatch, intervals, expected, strand
):
    monkeypatch.setattr(tempfile, "tempdir", str(tmp_path))
    frame = pd.DataFrame(
        {
            "chrom": ["chr1"] * len(intervals),
            "start": [a for a, b in intervals],
            "end": [b for a, b in intervals],
            "strand": [strand] * len(intervals),
        }
    )
    original = frame.copy(deep=True)

    result = list(api.redefine_regions(frame))

    assert [(interval.start, interval.end) for interval in result] == expected
    assert all(
        interval.chrom == "chr1" and interval.strand == strand for interval in result
    )
    assert all(left.end == right.start for left, right in zip(result, result[1:]))
    assert sum(interval.end - interval.start for interval in result) == max(
        b for a, b in intervals
    ) - min(a for a, b in intervals)
    assert_frame_equal(frame, original)


def test_rmats_bed_uses_skipped_exon_boundaries_and_inclusion_difference(
    api, tmp_path, monkeypatch
):
    monkeypatch.setattr(tempfile, "tempdir", str(tmp_path))
    # Sorting is the external bedtools boundary; projection uses real BedTool records.
    monkeypatch.setattr(api.bt.BedTool, "sort", lambda bed: bed)
    frame = pd.DataFrame(
        {
            "chr": ["chr1", "chr2"],
            "exonStart_0base": [100, 400],
            "exonEnd": [150, 425],
            "geneSymbol": ["GENE_A", "GENE_B"],
            "IncLevelDifference": [0.25, -0.5],
            "strand": ["+", "-"],
            "upstreamEE": [80, 380],
            "downstreamES": [200, 500],
        }
    )
    original = frame.copy(deep=True)
    records = list(api.make_rmats_bedtool_from_se(frame))
    assert [
        (r.chrom, r.start, r.end, r.name, float(r.score), r.strand) for r in records
    ] == [
        ("chr1", 100, 150, "GENE_A", 0.25, "+"),
        ("chr2", 400, 425, "GENE_B", -0.5, "-"),
    ]
    assert_frame_equal(frame, original)
