# k-vision-opencv

K1781 · 视觉算子绑定 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

纯 K 灰度图像帧算子内核（阈值二值化 / 3x3 盒滤波 / 梯度幅值），提前拦截空图与越界尺寸。

## 架构与安装

根门面 [`vision_opencv.k`](vision_opencv.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import vision_opencv;`：

```sh
k add kense-labs/k-vision-opencv --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](vision_opencv.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：图像宽高、算子模式 0..3 与像素灰度组合共 24 组状态。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
