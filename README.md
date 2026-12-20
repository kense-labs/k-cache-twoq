# k-cache-twoq

K0689 · 双队列淘汰 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

2Q 双队列缓存晋升引擎，首次访问进入 A1in 试用队列，幽灵队列 A1out 再次命中晋升至热队列 Am，严格维持有界容量。

## 架构与安装

根门面 [`cache_twoq.k`](cache_twoq.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import cache_twoq;`：

```sh
k add kense-labs/k-cache-twoq --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](cache_twoq.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：A1in/A1out/Am 存在位置组合与键合法性共 32 组晋升路由。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
