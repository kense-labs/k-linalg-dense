import std;
import linalg_dense from "..";
import math;
fn main() {
    let a = [1.0, 2.0, 3.0, 2.0, 4.0, 6.0]; let identity = [1.0, 0.0, 0.0, 1.0];
    var x: f64[6] = [0.0; 6];
    assert(linalg_dense::matmul(identity[..], 2, 2, a[..], 2, 3, x[..]) == 0);
    for i in 6 { assert(x[i] == a[i]); }
    let kernel = [-2.0, 1.0, 0.0]; var y: f64[2] = [7.0; 2];
    assert(linalg_dense::matmul(a[..], 2, 3, kernel[..], 3, 1, y[..]) == 0 && y[0] == 0.0 && y[1] == 0.0);
    let zero = [0.0, 0.0, 0.0, 0.0];
    assert(linalg_dense::matmul(zero[..], 2, 2, a[..], 2, 3, x[..]) == 0);
    for i in 6 { assert(x[i] == 0.0); }
    let big = [1.0e16, 1.0, -1.0e16]; let ones = [1.0, 1.0, 1.0];
    assert(linalg_dense::matmul(big[..], 1, 3, ones[..], 3, 1, y[0..1]) == 0 && y[0] == 1.0);
    assert(linalg_dense::dense_diagnostic(linalg_dense::matmul(big[..], 1, 3, ones[..], 1, 1, y[0..1])) == "invalid shape" && y[0] == 1.0);
    let huge = [1.0e300]; assert(linalg_dense::matmul(huge[..], 1, 1, huge[..], 1, 1, y[0..1]) == 2 && y[0] == 1.0);
    // NumPy 2.0.2 reference, PCG64 seed 418.
    let left = [-0.8691551089904336, -1.205098727062374, -1.0146653243951003, 0.0, 0.0, 0.0, 1.3193619609344782, 0.0, -1.4209691106030242, 0.0, 0.8316789683017143, 0.0];
    let right = [-0.26156753673311045, -0.5948571262881923, 1.9247397132448731, 1.410914026064838, 0.1243530479312132, -0.415508962165524, 0.6686797353119308, 0.27175205154782467];
    let reference = [-2.2183353431788135, -0.761665050487683, 0.16406668116670461, -0.5482067191085557, 0.4751012046428768, 0.4997035367036644];
    assert(linalg_dense::matmul(left[..], 3, 4, right[..], 4, 2, x[..]) == 0); for i in 6 { assert(abs(x[i] - reference[i]) < 1.0e-12); } print("E2E OK"); }
