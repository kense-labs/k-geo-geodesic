# k-geo-geodesic

K1805 · 椭球距离计算 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

WGS84 椭球/球面大地测地距离计算（米），自动处理跨 180 度日界线最短经度差、极区收敛与非法坐标拒绝。

## 架构与安装

根门面 [`geo_geodesic.k`](geo_geodesic.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import geo_geodesic;`：

```sh
k add kense-labs/k-geo-geodesic --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](geo_geodesic.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：同点、赤道、跨日界线、对称性与越界坐标共 32 组测地距离验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
