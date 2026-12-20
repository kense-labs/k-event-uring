# k-event-uring

K1086 · 异步环接口 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

异步提交环（io_uring）模型，维护 SQ 环形容量与操作码校验，满环时施压拒绝提交而不覆盖未消费项。

## 架构与安装

根门面 [`event_uring.k`](event_uring.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import event_uring;`：

```sh
k add kense-labs/k-event-uring --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](event_uring.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：环容量 4、已入队数 0..4、操作码 0..4 与用户数据 ID 共 48 组提交环验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
