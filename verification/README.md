# 有限域契约验证

- 实现提交 `c696bf35e8d591fdf3d7bbb5f7fc4444464bbf16`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为纯 K 四连通区域洪水填充(BFS)算子，在 4x4 有界网格按容差扩展连通域并返回填充像素数，拒绝越界种子与负容差。
- [独立判据及枚举](model.k) 生成 12 个观察值，期望为真的有 4 个，为假的有 8 个。
- 输入边界为种子坐标(-1..4)、容差(-1..20)与图样共 24 组连通填充验证。
- 契约文件 SHA-256 为 `11bc53705190b36b974cc70700ab1bb45d74e0e806df4aca3c73fc244342842d`。

## 结果

```text
states: 23 generated, 12 distinct, 0 left on queue, depth 2
actions (times enabled): Done=11 Evaluate=11
VERDICT: PASS
states: 25 generated, 13 distinct, 0 left on queue, depth 2
actions (times enabled): Done=12 Evaluate=12
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if seed_x < 0 || seed_x >= 4 || seed_y < 0 || seed_y >= 4 {` 改为 `    if seed_x < 0 || seed_x > 4 || seed_y < 0 || seed_y >= 4 {` 后，第 10 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
