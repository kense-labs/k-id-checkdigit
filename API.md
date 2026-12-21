# 通用校验位接口草案

建议导入名为 `id_checkdigit`。以下为讨论用伪签名，未承诺 K ABI。

```text
check_digit(payload: const u8[:], algo: i64, digit: u8&) -> i64
verify_with_check(full: const u8[:], algo: i64, valid: bool&) -> i64
append_check_digit(payload: const u8[:], algo: i64, out: u8[>..]&) -> i64
is_valid_luhn(full: const u8[:]) -> bool
is_valid_gs1(full: const u8[:]) -> bool
is_valid_iso7064(full: const u8[:]) -> bool
algo_name(algo: i64) -> const u8[:]
checkdigit_diagnostic(rc: i64) -> const u8[:]
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 标识参数与数据源，首个夹具使用「为通用校验位构造最小有效标识参数与数据源，调用 check_digit。对照组覆盖固定输入和两种数据长度」 |
| 成功 | 返回标识或采样结果，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。熵源或输入不足时不返回伪造结果 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
