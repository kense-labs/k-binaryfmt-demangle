# 有限域契约验证

- 实现提交 `a50e21a59a530fd2b2b8291bb0c37637e82ca599`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为Itanium C++ / Rust 符号名还原器，解析 _Z<len><ident><sig> 前缀并严格校验长度前缀不越过符号末尾。
- [独立判据及枚举](model.k) 生成 18 个观察值，期望为真的有 8 个，为假的有 10 个。
- 输入边界为合法 _Z 长度前缀符号、截断长度与非 _Z 输入共 24 组符号名还原。
- 契约文件 SHA-256 为 `d06ce9cce7bb95a521bea017623c47a3ee9e05aaa4f8b366c8094053a1b487da`。

## 结果

```text
states: 35 generated, 18 distinct, 0 left on queue, depth 2
actions (times enabled): Done=17 Evaluate=17
VERDICT: PASS
states: 37 generated, 19 distinct, 0 left on queue, depth 2
actions (times enabled): Done=18 Evaluate=18
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if name_len <= 0 || pos + name_len > sym.len {` 改为 `    if name_len <= 0 || pos > sym.len {` 后，第 6 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
