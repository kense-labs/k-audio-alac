# 有限域契约验证

- 实现提交 `5eca7ec395b50dc68419a20c316816746b6c60e9`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为纯 K Apple Lossless (ALAC) 魔数配置块校验器，验证帧长(<=16384)、位深(16/20/24/32)与声道(1..8)并计算解码帧字节。
- [独立判据及枚举](model.k) 生成 6 个观察值，期望为真的有 2 个，为假的有 4 个。
- 输入边界为帧长、位深(8/16/24)、声道数与采样率共 24 组 ALAC 验证。
- 契约文件 SHA-256 为 `9390edf2e0227847b812e813dc47bcd4649cc08ca7c86e6331b3b49bf57b5b1b`。

## 结果

```text
states: 11 generated, 6 distinct, 0 left on queue, depth 2
actions (times enabled): Done=5 Evaluate=5
VERDICT: PASS
states: 13 generated, 7 distinct, 0 left on queue, depth 2
actions (times enabled): Done=6 Evaluate=6
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if !core::valid_alac_depth(req.bit_depth) {` 改为 `    if req.bit_depth <= 0 {` 后，第 1 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
