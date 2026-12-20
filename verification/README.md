# 有限域契约验证

- 实现提交 `87a97cedd218ec12d713957ad4ef25d439798545`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为协议消息序列一致性检验器，校验握手（HELLO=1）-> 数据（DATA=2）-> 结束（CLOSE=3）状态机合法转换并拦截关闭后冗余帧。
- [独立判据及枚举](model.k) 生成 27 个观察值，期望为真的有 1 个，为假的有 26 个。
- 输入边界为3 帧消息序列所有合法与非法协议转换组合共 36 组一致性判定。
- 契约文件 SHA-256 为 `c78c8f9fa2c0b23cb1c863d10c9a93dfd732b11cd08fc75d3533f044c1003cfa`。

## 结果

```text
states: 53 generated, 27 distinct, 0 left on queue, depth 2
actions (times enabled): Done=26 Evaluate=26
VERDICT: PASS
states: 55 generated, 28 distinct, 0 left on queue, depth 2
actions (times enabled): Done=27 Evaluate=27
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if st != 2 {` 改为 `    if st == 99 {` 后，第 4 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
