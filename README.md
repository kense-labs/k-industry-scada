# k-industry-scada

K1847 · 遥测标签目录 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

SCADA 遥测标签目录管理，按区域过滤有效测点标签并隔离坏质量标签，确保无效/缺测测点不计入有效标签汇总。

## 架构与安装

根门面 [`industry_scada.k`](industry_scada.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import industry_scada;`：

```sh
k add kense-labs/k-industry-scada --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](industry_scada.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：区域过滤、好/坏质量标签混合与空目录共 16 组 SCADA 目录验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
