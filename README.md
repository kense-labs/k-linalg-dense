# k-linalg-dense

K1601 · 稠密矩阵运算 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

行主序有限 f64 矩阵乘法，逐项补偿求和。每个维度 1–1048576，输出最多 4194304 项。拒绝非有限输入及无法表示的结果，完成后再写入输出。未提供分解或任意条件数误差保证。

## 架构与安装

公开接口与实现位于 [`linalg_dense.k`](linalg_dense.k)。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import linalg_dense;`：

```sh
k add kense-labs/k-linalg-dense --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](linalg_dense.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：左右矩阵的四个维度各 0–3，左矩阵按行常值、右矩阵按列常值，独立闭式乘积逐项校验并检查哨兵未被破坏。端到端对照 NumPy 2.0.2 固定样本，覆盖单位、非方、零矩阵、零空间残差、消去与溢出。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
