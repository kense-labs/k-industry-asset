# k-industry-asset

K1858 · 设备资产标识 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

ISA-95 工业设备资产四级层级标识编码 (Site/Area/Line/Unit)，校验各级正整数界限并生成确定性唯一资产编码。

## 架构与安装

根门面 [`industry_asset.k`](industry_asset.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import industry_asset;`：

```sh
k add kense-labs/k-industry-asset --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](industry_asset.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：合法与越界四级工厂资产坐标共 16 组资产标识验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
