# 有限域契约验证

- 实现提交 `b2e7bac017c4a9f2d9bc95878cf3e0e1de9c31d9`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为通用校验位计算与验证引擎，支持 Luhn(0)、GS1 Mod-10(1) 与 ISO 7064 Mod-11-2(2) 三种标准校验算法。
- [独立判据及枚举](model.k) 生成 20 个观察值，期望为真的有 6 个，为假的有 14 个。
- 输入边界为枚举算法编号 -1..3 与合法数字载荷及非数字载荷，验证算法范围校验与生成校验位后整串验签必通过。
- 契约文件 SHA-256 为 `21836efba2c22f905ffc94a043f5822c811a790e43ccaf5ff5db999bfc72265a`。

## 结果

```text
states: 39 generated, 20 distinct, 0 left on queue, depth 2
actions (times enabled): Done=19 Evaluate=19
VERDICT: PASS
states: 41 generated, 21 distinct, 0 left on queue, depth 2
actions (times enabled): Done=20 Evaluate=20
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `if algo < 0 || algo > 2` 改为 `if algo < 0 || algo > 1` 后，第 12 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
