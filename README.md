# k-web-middleware

K0442 · 请求处理链 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

请求链依次检查认证状态、正文上限与路由，错误短路并保留执行序列。预设三个处理步骤。

## 架构与安装

公开接口与实现位于 [`web_middleware.k`](web_middleware.k)。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import web_middleware;`：

```sh
k add kense-labs/k-web-middleware --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](web_middleware.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：认证、路由存在性和请求大小与上限的组合，终止后不可继续处理。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
