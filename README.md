# k-linalg-dense

K1601 · 稠密矩阵运算 · **实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

行主序有限 f64 矩阵乘法，逐项补偿求和。每个维度 1–1048576，输出最多 4194304 项。拒绝非有限输入及无法表示的结果，完成后再写入输出。未提供分解或任意条件数误差保证。

## 使用与验证

在消费项目运行 `k add kense-labs/k-linalg-dense` 和 `k lock`，然后在源码中使用 `import linalg_dense;`。

[实现](linalg_dense.k) · [端到端示例](tests/e2e.k) · [验证记录与反例](verification/README.md)

~~~sh
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
~~~

左右矩阵的四个维度各 0–3，左矩阵按行常值、右矩阵按列常值，独立闭式乘积逐项校验并检查哨兵未被破坏。端到端对照 NumPy 2.0.2 固定样本，覆盖单位、非方、零矩阵、零空间残差、消去与溢出。

[设计](DESIGN.md)、[接口草案](API.md)和[验收规划](ACCEPTANCE.md)保留立项时的约定。已验证边界以当前证据为准。
