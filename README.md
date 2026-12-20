# k-business-address

K1896 · 邮寄地址结构 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

结构化国际邮寄地址解析 (CC|POSTAL|CITY|STREET)，校验 ISO-3166 二位大写国家码、邮编与必填城市/街道字段。

## 架构与安装

根门面 [`business_address.k`](business_address.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import business_address;`：

```sh
k add kense-labs/k-business-address --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](business_address.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：合法多国地址、非法国家码、缺段与空邮编共 16 组地址解析验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
