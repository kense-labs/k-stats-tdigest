# k-stats-tdigest

K1659 · 分位摘要 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

有序加权质心压缩（t-digest 风格分位摘要），在预算上限内合并邻近质心并严格保持总权重与加权均值守恒。

## 架构与安装

根门面 [`stats_tdigest.k`](stats_tdigest.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import stats_tdigest;`：

```sh
k add kense-labs/k-stats-tdigest --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](stats_tdigest.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：质心上限预算与样本数量共 24 组状态。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
