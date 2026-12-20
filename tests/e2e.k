import std;
import math;
import stats_tdigest from "..";

fn main() {
    let xs = [10.0, 2.0, 8.0, 4.0, 6.0, 12.0];
    let r = stats_tdigest::compress_quantiles(xs[..], 3);
    assert(r.ok && r.centroids == 3 && abs(r.total_weight - 6.0) < 1.0e-12 && abs(r.weighted_mean - 7.0) < 1.0e-12);
    assert(r.means[0] <= r.means[1] && r.means[1] <= r.means[2]);

    let bad = stats_tdigest::compress_quantiles(xs[..], 0);
    assert(!bad.ok && bad.rc == 1);
    assert(stats_tdigest::tdigest_diagnostic(bad.rc) == "invalid sample size or centroid budget");
    print("E2E OK");
}
