# V2Ray Flutter 客户端

一个类似 v2rayN 的 Flutter 跨平台 V2Ray 代理客户端应用。

## 功能特性

### 服务器管理
- 添加、编辑、删除代理服务器
- 支持多种协议：VMess、VLESS、Shadowsocks、Trojan
- 快速复制服务器配置
- 一键连接/断开

### 分组功能
- 将服务器分组管理
- 新建、编辑、删除分组
- 灵活的分组切换

### 连接管理
- 实时显示连接状态
- 流量统计（上传、下载速度）
- 总流量计算
- 连接时长显示

### 日志系统
- 详细的操作日志
- 多级日志显示（DEBUG、INFO、WARN、ERROR）
- 日志清空功能

### 设置选项
- 自动连接上次使用的服务器
- 开机自启选项
- 深色模式支持
- 多语言支持（目前为中文）
- 日志级别调整
- 配置导入/导出（开发中）

## 项目结构

```
lib/
├── main.dart                 # 应用入口
├── models/
│   └── proxy_models.dart    # 数据模型（服务器、分组、连接统计）
├── providers/
│   ├── proxy_provider.dart      # 服务器和分组管理
│   ├── connection_provider.dart # 连接状态管理
│   └── settings_provider.dart   # 应用设置管理
├── screens/
│   ├── home_screen.dart         # 主页面
│   ├── servers_screen.dart      # 服务器列表页面
│   ├── groups_screen.dart       # 分组管理页面
│   ├── logs_screen.dart         # 日志页面
│   └── settings_screen.dart     # 设置页面
└── widgets/
    ├── server_list_item.dart    # 服务器列表项
    ├── add_server_dialog.dart   # 添加/编辑服务器对话框
    └── group_item.dart          # 分组列表项
```

## 快速开始

### 环境要求
- Flutter SDK >= 3.0.0
- Dart SDK (包含在 Flutter 中)

### 安装依赖

```bash
flutter pub get
```

### 运行应用

```bash
flutter run
```

### 构建应用

**Android:**
```bash
flutter build apk --release
```

**iOS:**
```bash
flutter build ios --release
```

**Web:**
```bash
flutter build web --release
```

**Windows/macOS:**
```bash
flutter build windows --release
flutter build macos --release
```

## 使用指南

### 添加服务器

1. 在"服务器"标签页中，点击右下角的"+"按钮
2. 填写服务器信息：
   - 服务器名称：自定义名称
   - 协议：选择 VMess、VLESS、Shadowsocks 或 Trojan
   - 服务器地址：服务器 IP 或域名
   - 端口：服务器端口
   - 协议特定参数（如 UUID、密码等）
   - Host、Path 等可选参数
   - 选择所属分组
3. 点击"保存"

### 连接服务器

1. 在服务器列表中找到要连接的服务器
2. 点击"连接"按钮
3. 在顶部卡片中可以查看连接状态和流量统计
4. 点击"断开连接"可断开连接

### 管理分组

1. 在"分组"标签页中管理分组
2. 点击"新建分组"创建新分组
3. 可编辑或删除分组（默认分组无法删除）

### 查看日志

- 在"日志"标签页中查看应用运行日志
- 支持多个日志级别过滤
- 可清空所有日志

### 调整设置

- 在"设置"标签页中调整应用参数
- 包括自动连接、深色模式等选项

## 主要依赖

- `provider`: 状态管理
- `get`: 路由管理
- `uuid`: UUID 生成
- `sqflite`: 本地数据库
- `dio`: HTTP 客户端
- `intl`: 国际化

## 开发中的功能

- [ ] 配置导入/导出
- [ ] 订阅链接支持
- [ ] 系统托盘集成
- [ ] 自动更新检查
- [ ] 流量限制
- [ ] PAC 模式支持
- [ ] 路由规则配置

## 贡献

欢迎提交 Issue 和 Pull Request！

## 许可证

MIT License

## 项目信息

- 版本：1.0.0
- 开发者：Your Name
- 最后更新：2025年11月28日

## 常见问题

### Q: 应用如何连接到实际的代理服务器？

A: 当前版本主要展示 UI 框架和功能设计。实际连接功能需要集成 V2Ray 核心或 HTTP 代理库。建议使用 `v2ray-core` 或通过 native 插件集成。

### Q: 如何导入 v2rayN 的配置？

A: 导入/导出功能目前正在开发中。后续版本会支持标准的 V2Ray 配置格式导入。

### Q: 是否支持 iOS？

A: 代码在 iOS 上可编译运行，但某些原生功能（如系统托盘）需要额外开发。

## 反馈

如有问题或建议，欢迎通过以下方式联系：
- 提交 GitHub Issue
- 发送邮件反馈
