"""The published helper copies accept synthetic counts and BED coordinates."""
import importlib.util
from pathlib import Path

import pandas as pd
import pytest


@pytest.fixture(params=['07_subset_jxc', '14_rbp-maps_with_controls'])
def junctions(request):
    path = Path(__file__).resolve().parents[1] / 'scripts' / request.param / 'subset_jxc_only_modified.py'
    spec = importlib.util.spec_from_file_location('junction_helpers', path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


@pytest.mark.parametrize('first,second,expected', [('1,3', '5,7', 4.0), ('3', '6,9', 6.0), ('0,0', '0,0', 0.0)])
def test_junction_average_weights_each_replicate_equally(junctions, first, second, expected):
    row = pd.Series({'IJC_SAMPLE_1': first, 'IJC_SAMPLE_2': second})
    assert junctions.get_avg_inclusion_count(row) == expected



@pytest.mark.parametrize('strand', ['+', '-'])
def test_skipped_exon_junction_uses_upstream_end_and_downstream_start(junctions, strand):
    row = pd.Series({'chr': 'chr2', 'upstreamEE': '10', 'downstreamES': '40', 'strand': strand})
    interval = junctions.get_jx_region_as_interval(row, 'synthetic-event', event='se')
    assert (interval.chrom, interval.start, interval.end, interval.name, interval.strand) == ('chr2', 10, 40, 'synthetic-event', strand)


def test_interval_constructor_retains_bed6_coordinates(junctions):
    interval = junctions.create_interval_from_list(['chr2', '10', '20', 'synthetic-event', '7', '+'])
    assert (interval.chrom, interval.start, interval.end, interval.name, interval.score, interval.strand) == ('chr2', 10, 20, 'synthetic-event', '7', '+')
