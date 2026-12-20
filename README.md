# k-pixels-flood

K1433 · 连通填充 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

纯 K 四连通区域洪水填充(BFS)算子，在 4x4 有界网格按容差扩展连通域并返回填充像素数，拒绝越界种子与负容差。

## 架构与安装

根门面 [`pixels_flood.k`](pixels_flood.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import pixels_flood;`：

```sh
k add kense-labs/k-pixels-flood --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](pixels_flood.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：种子坐标(-1..4)、容差(-1..20)与图样共 24 组连通填充验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
