# 有限域契约验证

- 实现提交 `40f0ab08fba393670ec049b361a146832741d344`，工具 `k v0.4.1-65-gaa152f5 (runtime ad0b647c1a57)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为行主序有限 f64 矩阵乘法，逐项补偿求和。每个维度 1–1048576，输出最多 4194304 项。拒绝非有限输入及无法表示的结果，完成后再写入输出。未提供分解或任意条件数误差保证。
- [独立判据及枚举](model.k) 生成 256 个观察值，期望为真的有 27 个，为假的有 229 个。
- 输入边界为左右矩阵的四个维度各 0–3，左矩阵按行常值、右矩阵按列常值，独立闭式乘积逐项校验并检查哨兵未被破坏。端到端对照 NumPy 2.0.2 固定样本，覆盖单位、非方、零矩阵、零空间残差、消去与溢出。
- 契约文件 SHA-256 为 `e125739b5191e36f8582a7cc024a5d2363fdb5bcc906a3b1770f3679f380353c`。

## 结果

```text
states: 511 generated, 256 distinct, 0 left on queue, depth 2
actions (times enabled): Done=255 Evaluate=255
VERDICT: PASS
states: 513 generated, 257 distinct, 0 left on queue, depth 2
actions (times enabled): Done=256 Evaluate=256
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `rows != k` 改为 `rows <= k` 后，第 85 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
