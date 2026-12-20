# 有限域契约验证

- 实现提交 `9b70b2302a6e536a13a094969246db379bb685e1`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为2Q 双队列缓存晋升引擎，首次访问进入 A1in 试用队列，幽灵队列 A1out 再次命中晋升至热队列 Am，严格维持有界容量。
- [独立判据及枚举](model.k) 生成 24 个观察值，期望为真的有 16 个，为假的有 8 个。
- 输入边界为A1in/A1out/Am 存在位置组合与键合法性共 32 组晋升路由。
- 契约文件 SHA-256 为 `2a9f576bf1e0ba0e5c0767664d0427792811392b5d6fc4d01cabacf72f564289`。

## 结果

```text
states: 47 generated, 24 distinct, 0 left on queue, depth 2
actions (times enabled): Done=23 Evaluate=23
VERDICT: PASS
states: 49 generated, 25 distinct, 0 left on queue, depth 2
actions (times enabled): Done=24 Evaluate=24
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if in_a1out {` 改为 `    if !in_a1out {` 后，第 2 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
