# 快速开始指南

## 项目设置

### 1. 获取依赖

```bash
cd /home/zara/文档/rapture
flutter pub get
```

### 2. 运行应用

**开发模式：**
```bash
flutter run
```

**指定设备运行：**
```bash
# 列出可用设备
flutter devices

# 在特定设备上运行
flutter run -d <device_id>
```

## 项目功能速览

### 📱 主界面
- **服务器标签页**：查看和管理所有代理服务器
- **分组标签页**：创建和管理服务器分组
- **日志标签页**：查看应用运行日志
- **设置标签页**：调整应用设置

### 🔌 服务器管理
1. 点击右下角 **+** 按钮添加新服务器
2. 填写服务器信息（名称、地址、端口等）
3. 选择协议（VMess、VLESS、Shadowsocks、Trojan）
4. 指定所属分组
5. 点击"保存"

### 🎯 连接管理
1. 在服务器列表中选择要连接的服务器
2. 点击"连接"按钮
3. 顶部卡片显示实时连接状态和流量统计
4. 点击"断开连接"断开连接

### 📁 分组功能
1. 进入"分组"标签页
2. 点击"新建分组"创建新分组
3. 可编辑或删除分组

### 📝 查看日志
- 所有应用操作都会被记录在日志中
- 支持不同的日志级别
- 可清空日志记录

## 代码结构说明

```
lib/
├── main.dart              # 应用入口，初始化 Provider
├── models/
│   └── proxy_models.dart  # 数据模型
│       ├── ProxyServer    # 代理服务器
│       ├── ProxyGroup     # 服务器分组
│       └── ConnectionStats # 连接统计
├── providers/             # 状态管理
│   ├── proxy_provider.dart       # 服务器和分组管理
│   ├── connection_provider.dart  # 连接状态管理
│   └── settings_provider.dart    # 应用设置管理
├── screens/              # UI 页面
│   ├── home_screen.dart          # 导航和主页面
│   ├── servers_screen.dart       # 服务器列表页面
│   ├── groups_screen.dart        # 分组管理页面
│   ├── logs_screen.dart          # 日志显示页面
│   └── settings_screen.dart      # 设置页面
└── widgets/              # 可复用组件
    ├── server_list_item.dart     # 服务器列表项
    ├── add_server_dialog.dart    # 添加服务器对话框
    └── group_item.dart           # 分组列表项
```

## 关键技术栈

| 功能 | 库 |
|------|------|
| 状态管理 | Provider |
| 路由导航 | Material Navigation |
| 数据序列化 | json_serializable |
| UUID 生成 | uuid |
| 国际化 | intl |

## 常见开发任务

### 添加新的代理协议

1. 在 `ProxyServer` 模型中添加必要字段
2. 在 `AddServerDialog` 中添加相应的 UI 字段
3. 在 `server_list_item.dart` 中更新协议颜色识别

### 添加新的设置选项

1. 在 `SettingsProvider` 中添加状态变量和对应的 getter/setter
2. 在 `SettingsScreen` 中添加 UI 控件
3. 在 `main.dart` 中确保持久化该设置

### 集成真实的代理功能

需要实现以下接口：
- 连接到代理服务器
- 获取实时流量统计
- 处理代理错误和断线重连

建议方案：
- 使用 native 插件调用 V2Ray Core
- 或通过 HTTP 请求与本地代理守护进程通信

## 故障排除

### 编译错误

```bash
# 清理项目
flutter clean

# 重新获取依赖
flutter pub get

# 分析代码
flutter analyze
```

### 运行时错误

查看日志页面的错误信息，或使用以下命令查看详细日志：

```bash
flutter run -v
```

### 性能优化

- 使用 `--release` 构建用于生产环境
- 在模拟器上运行性能会较慢，建议用真实设备测试

## 构建生产版本

**Android APK:**
```bash
flutter build apk --release
```

**Android App Bundle:**
```bash
flutter build appbundle --release
```

**iOS:**
```bash
flutter build ios --release
```

**Web:**
```bash
flutter build web --release
```

## 进一步阅读

- [Flutter 官方文档](https://flutter.dev/docs)
- [Provider 状态管理](https://pub.dev/packages/provider)
- [V2Ray 项目](https://github.com/v2fly/v2ray-core)
- [v2rayN 项目](https://github.com/2dust/v2rayN)
