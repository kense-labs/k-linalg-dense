import std;
import linalg_dense from "..";
fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    var k = 0;
    for m in 4 { for n in 4 { for inner in 4 { for rows in 4 {
        var a: f64[9] = [0.0; 9]; var b: f64[9] = [0.0; 9];
        for i in m { for j in inner { a[i * inner + j] = i + 1; } }
        for i in rows { for j in n { b[i * n + j] = j - 1; } }
        var out: f64[9] = [77.0; 9]; let rc = linalg_dense::matmul(a[0..m * inner], m, inner, b[0..rows * n], rows, n, out[0..m * n]);
        let want = m > 0 && n > 0 && inner > 0 && inner == rows;
        var ok = true;
        for pos in 9 {
            if want && pos < m * n { ok = ok && out[pos] == inner * (pos / n + 1) * (pos % n - 1); } else { ok = ok && out[pos] == 77.0; }
        }
        law(k, want, rc == 0, ok); k += 1;
    } } } }
}
