import std;
import math;
import stats_tdigest from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let budgets = [0, 1, 4, 16];
    let ns = [1, 4, 10];
    for bi in 0..4 {
        let b = budgets[bi];
        for ni in 0..3 {
            let n = ns[ni];
            var xs: f64[>..] = [];
            var exact_sum = 0.0;
            for i in 0..n {
                let v = (i * 3 + 1) * 1.0;
                xs.push(v);
                exact_sum += v;
            }
            let res = stats_tdigest::compress_quantiles(xs[..], b);
            let exp = b >= 1 && b <= 16;
            let post = if exp {
                res.rc == 0 && res.centroids <= b && abs(res.total_weight - (n * 1.0)) < 1.0e-12 && abs(res.weighted_mean - exact_sum / (n * 1.0)) < 1.0e-11
            } else {
                res.rc == 1
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
