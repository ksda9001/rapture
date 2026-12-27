# rapture — Flutter 代理客户端 UI 原型

[English](README.en.md)

一个受 v2rayN 启发、基于 Flutter 的代理配置管理界面与功能设计原型。应用展示服务器、分组、连接、统计、日志和设置等常见管理页面。

> **重要：当前版本模拟连接状态及流量统计，不包含真实 V2Ray/Xray 连接核心，不会建立实际代理隧道。**

## 3 分钟体验 UI（不会连接真实代理）

在下文的 Linux 本地开发环境启动后：

1. 打开「服务器」页面，选择添加。创建纯测试条目：名称 Demo、地址 demo.invalid（保留测试域名）、端口 10000、任意已有协议选项；不要填真实凭据。
2. 在「分组」创建 Demo 分组并测试条目归组、搜索和编辑。
3. 点击连接后，界面应在短暂等待后显示模拟的连接时长和上传/下载数据；点击断开后应回到未连接状态。

**这些数据是程序模拟的，不代表网络成功建立。** 退出后若测试条目丢失，符合当前内存状态实现；它不是旧数据迁移问题。真实连接、安全设置和持久化均需后续实现并验证。

## 已实现与未实现

| 功能 | 当前状态 |
| --- | --- |
| 服务器 | 添加、编辑、删除、复制、搜索与分组；模型包含 VMess、VLESS、Shadowsocks、Trojan 等协议选项 |
| 分组 | 默认分组、创建、修改、删除和归组 |
| 连接 | 模拟连接/断开、连接时长及流量速度和累计数据 |
| 日志和设置 | 日志展示、级别筛选及设置界面；不代表真实网络日志或系统级功能已集成 |
| 本地持久化 | 服务器/分组状态在当前 Provider 内存中维护；尚未实现完整的跨重启存储 |
| 平台 | 当前仅提交 Linux runner；其他平台的原生工程与支持情况尚未验证 |

## 环境与本地查看

- Flutter SDK，以及满足 [pubspec.yaml](pubspec.yaml) 的 Dart 3.x（>= 3.0.0，< 4.0.0）。
- Linux 桌面开发需要 Flutter 的相应系统工具链。

```sh
flutter pub get
flutter run -d linux
```

用于本地观察 UI 的构建命令为 `flutter build linux`。中文为当前主要界面语言；其他语言、系统代理与跨平台支持需要进一步开发。文档核对未执行构建。

## 项目结构

- [lib/main.dart](lib/main.dart)：应用入口及 Material 3 界面。
- [lib/models](lib/models)：服务器、分组和连接统计模型。
- [lib/providers](lib/providers)：服务器与分组、模拟连接及设置状态。
- [lib/screens](lib/screens)：主页、服务器、分组、日志、设置页面。
- [lib/widgets](lib/widgets)：服务器条目、编辑窗口与分组组件。
- [linux](linux)：当前仓库包含的 Linux runner。

主要依赖以 pubspec 为准：provider、path_provider、uuid、intl。

## 开发计划与限制

真实代理核心、持久化、导入导出、订阅管理、系统托盘、自动更新、路由/PAC 与流量限制仍属于待完成或待验证范围。不要把模拟连接及统计用于真实网络或隐私判断。

相关原始文档：[Getting Started](GETTING_STARTED.md) · [Demo Guide](DEMO_GUIDE.md) · [Project Summary](PROJECT_SUMMARY.md) · [Material 3 更新](MATERIAL3_UPDATE.md)。其中的历史开发状态应按当前源码重新核对。

## 许可证与反馈

原 README 声明 MIT License；当前仓库没有独立 LICENSE 文件。欢迎通过 Issue 或 Pull Request 反馈。
