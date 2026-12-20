# k-audio-alac

K1550 · 苹果无损音频 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

纯 K Apple Lossless (ALAC) 魔数配置块校验器，验证帧长(<=16384)、位深(16/20/24/32)与声道(1..8)并计算解码帧字节。

## 架构与安装

根门面 [`audio_alac.k`](audio_alac.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import audio_alac;`：

```sh
k add kense-labs/k-audio-alac --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](audio_alac.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：帧长、位深(8/16/24)、声道数与采样率共 24 组 ALAC 验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
