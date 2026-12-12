# 显式状态枚举接口草案

建议导入名为 `verify_model`。以下为讨论用伪签名，未承诺 K ABI。

```text
enumerate_states(input, options) -> Result
model_diagnostic(error) -> Diagnostic
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 规则与验证证据，首个夹具使用「为显式状态枚举构造最小有效规则与验证证据，调用 enumerate_states。对照组覆盖正确样本与仅修改一个条件的变体」 |
| 成功 | 返回判定和复现信息，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。超时或无覆盖时禁止通过 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
