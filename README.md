# k-web-middleware

K 语言的请求处理链库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

请求链依次检查认证状态、正文上限与路由，错误短路并保留执行序列。预设三个处理步骤。

## 使用

```k
import web_middleware from "kense-labs/k-web-middleware@main";
```

[实际接口](web_middleware.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为认证、路由存在性和请求大小与上限的组合，终止后不可继续处理。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
