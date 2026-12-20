# k-verify-conformance

K0875 · 协议一致性检查 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

协议消息序列一致性检验器，校验握手（HELLO=1）-> 数据（DATA=2）-> 结束（CLOSE=3）状态机合法转换并拦截关闭后冗余帧。

## 架构与安装

根门面 [`verify_conformance.k`](verify_conformance.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import verify_conformance;`：

```sh
k add kense-labs/k-verify-conformance --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](verify_conformance.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：3 帧消息序列所有合法与非法协议转换组合共 36 组一致性判定。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
