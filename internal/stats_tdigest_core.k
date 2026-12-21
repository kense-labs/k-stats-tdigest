namespace stats_tdigest_core;

import std;

inline fn sort_vals(a: f64[:], n: i64) {
    for i in 0..n {
        for j in (i + 1)..n {
            if a[j] < a[i] { let t = a[i]; a[i] = a[j]; a[j] = t; }
        }
    }
}
