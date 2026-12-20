# k-db-mongodb

K0641 · 文档数据库 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

发送 MongoDB OP_MSG find 命令，支持空过滤和 limit，返回按请求编号关联的原始 BSON 响应。未实现握手、鉴权与游标续页。

## 架构与安装

公开接口与实现位于 [`db_mongodb.k`](db_mongodb.k)。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import db_mongodb;`：

```sh
k add kense-labs/k-db-mongodb --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](db_mongodb.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：请求与响应编号 0 到 7 交叉匹配，拒绝时不输出文档。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
