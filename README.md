# k-db-mongodb

K 语言的文档数据库库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

发送 MongoDB OP_MSG find 命令，支持空过滤和 limit，返回按请求编号关联的原始 BSON 响应。未实现握手、鉴权与游标续页。

## 使用

```k
import db_mongodb from "kense-labs/k-db-mongodb@main";
```

[实际接口](db_mongodb.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为请求与响应编号 0 到 7 交叉匹配，拒绝时不输出文档。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
