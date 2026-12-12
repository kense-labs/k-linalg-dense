namespace linalg_dense;
import std;
import math;
fn dense_diagnostic(rc: i64) -> const u8[:] {
    if rc == 1 { return "invalid shape"; } if rc == 2 { return "non-finite result"; } if rc == 3 { return "invalid value"; } return "ok";
}
fn matmul(a: const f64[:], m: i64, k: i64, b: const f64[:], rows: i64, n: i64, out: f64[:]) -> i64 {
    if m <= 0 || n <= 0 || k <= 0 || m > 1048576 || n > 1048576 || k > 1048576 || rows != k || m * k != a.len || k * n != b.len || m * n != out.len || m * n > 4194304 { return 1; }
    for v in a { if !is_finite(v) { return 3; } } for v in b { if !is_finite(v) { return 3; } }
    var product: f64[>..] = []; product.resize(out.len, 0.0);
    for i in m { for j in n {
        var sum = 0.0; var correction = 0.0;
        for t in k {
            let v = a[i * k + t] * b[t * n + j]; let next = sum + v;
            if abs(sum) >= abs(v) { correction += (sum - next) + v; } else { correction += (v - next) + sum; }
            sum = next;
        }
        let value = sum + correction; if !is_finite(value) { return 2; } product[i * n + j] = value;
    } }
    for i in out.len { out[i] = product[i]; } return 0;
}
