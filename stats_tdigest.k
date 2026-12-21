namespace stats_tdigest;

import std;
import .internal.stats_tdigest_core;

struct DigestSummary {
    ok:            bool    = false,
    rc:            i64     = 0,
    centroids:     i64     = 0,
    total_weight:  f64     = 0.0,
    weighted_mean: f64     = 0.0,
    means:         f64[16] = [0.0; 16],
    weights:       f64[16] = [0.0; 16],
}

inline fn tdigest_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "invalid sample size or centroid budget";
}

inline fn compress_quantiles(xs: const f64[:], max_centroids: i64) -> DigestSummary {
    let n = xs.len;
    if n < 1 || n > 32 || max_centroids < 1 || max_centroids > 16 {
        return DigestSummary { ok: false, rc: 1, .. };
    }
    var buf: f64[32] = [0.0; 32];
    for i in 0..n { buf[i] = xs[i]; }
    stats_tdigest_core::sort_vals(buf[..], n);
    let k = if n < max_centroids { n } else { max_centroids };
    var out = DigestSummary { ok: true, rc: 0, centroids: k, .. };
    var wsum = 0.0;
    var wm = 0.0;
    for c in 0..k {
        let start = (c * n) / k;
        let end = ((c + 1) * n) / k;
        var s = 0.0;
        let cnt = end - start;
        for i in start..end { s += buf[i & 31]; }
        let w = cnt * 1.0;
        let m = s / w;
        out.means[c] = m;
        out.weights[c] = w;
        wsum += w;
        wm += m * w;
    }
    out.total_weight = wsum;
    out.weighted_mean = wm / wsum;
    return out;
}
