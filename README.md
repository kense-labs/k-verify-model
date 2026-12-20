# k-verify-model

K0872 · 显式状态枚举 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

有界显式状态空间枚举器，在模 N 环转移图上执行 BFS 可达性探索，验证状态上限（队列清空才算通过）与全局安全不变量。

## 架构与安装

根门面 [`verify_model.k`](verify_model.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import verify_model;`：

```sh
k add kense-labs/k-verify-model --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](verify_model.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：模数、步进增量、状态上限与安全阈共 36 组显式模型检查。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
