# V2Ray Flutter 客户端 - 完整项目索引

## 📚 项目文档导航

### 🎯 必读文档
1. **[README.md](README.md)** - 项目概述和功能介绍
2. **[PROJECT_SUMMARY.md](PROJECT_SUMMARY.md)** - 项目完成总结和技术细节
3. **[GETTING_STARTED.md](GETTING_STARTED.md)** - 开发环境搭建和快速开始
4. **[DEMO_GUIDE.md](DEMO_GUIDE.md)** - 应用使用演示和截图

---

## 📂 源代码文件结构

### 核心应用文件

#### 入口点
- **`lib/main.dart`** - 应用主入口
  - 初始化 Provider 状态管理
  - 配置主题（浅色/深色）
  - 设置国际化

### 数据模型层 (`lib/models/`)

#### `proxy_models.dart` - 数据类定义
```
ProxyServer          - 代理服务器模型
ProxyGroup           - 服务器分组模型
ConnectionStats      - 连接统计数据模型
```

### 状态管理层 (`lib/providers/`)

#### `proxy_provider.dart` - 代理服务器管理
- **类**: `AppProxyProvider` (extends ChangeNotifier)
- **功能**:
  - 添加/编辑/删除服务器
  - 创建/编辑/删除分组
  - 搜索和过滤服务器
  - 服务器分组管理

#### `connection_provider.dart` - 连接状态管理
- **类**: `ConnectionProvider` (extends ChangeNotifier)
- **功能**:
  - 连接/断开代理服务器
  - 实时流量统计更新
  - 流量数据格式化
  - 连接状态追踪

#### `settings_provider.dart` - 应用设置管理
- **类**: `SettingsProvider` (extends ChangeNotifier)
- **功能**:
  - 自动连接配置
  - 开机自启设置
  - 深色模式切换
  - 语言选择
  - 日志级别调整

### UI 层 - 屏幕 (`lib/screens/`)

#### `home_screen.dart` - 主导航屏幕
- 底部导航栏（4 个标签页）
- 页面切换管理
- AppBar 标题更新

#### `servers_screen.dart` - 服务器列表页面
- 连接状态实时卡片
- 搜索功能
- 分组过滤标签
- 服务器列表展示
- 浮动添加按钮

#### `groups_screen.dart` - 分组管理页面
- 分组列表展示
- 新建分组对话框
- 编辑分组对话框
- 分组删除功能

#### `logs_screen.dart` - 日志查看页面
- 日志列表展示
- 日志级别标记
- 时间显示
- 日志清空功能

#### `settings_screen.dart` - 设置页面
- 连接设置组
- 应用设置组
- 高级设置组
- 关于信息组
- 导入/导出按钮

### UI 层 - 组件 (`lib/widgets/`)

#### `server_list_item.dart` - 服务器列表项
- 协议图标和颜色
- 服务器信息显示
- 编辑/复制/删除/连接按钮
- 选中状态高亮

#### `add_server_dialog.dart` - 服务器编辑对话框
- 多协议支持字段
- 动态表单生成
- 表单验证
- 保存功能

#### `group_item.dart` - 分组列表项
- 分组图标
- 服务器计数
- 编辑/删除菜单

### 配置文件

#### `pubspec.yaml` - 项目依赖配置
```yaml
名称: v2ray_flutter
主要依赖:
  - flutter (SDK)
  - provider (^6.0.0)     # 状态管理
  - path_provider (^2.1.0) # 文件系统
  - uuid (^4.0.0)         # UUID 生成
  - intl (^0.19.0)        # 国际化
```

#### `analysis_options.yaml` - 代码分析规则
- 包含 Flutter 官方规则
- 定义代码质量标准
- 错误和警告配置

#### `.gitignore` - Git 忽略配置
- Flutter 生成文件
- 构建输出
- IDE 配置

---

## 🔄 数据流图

```
┌─────────────────────────────────────────────────────────┐
│                       数据流                             │
├─────────────────────────────────────────────────────────┤
│                                                           │
│  UI Layer (Screens & Widgets)                            │
│  ├── ServerScreen                                        │
│  ├── GroupsScreen                                        │
│  ├── LogsScreen                                          │
│  └── SettingsScreen                                      │
│            ↓                                              │
│  State Management Layer (Providers)                      │
│  ├── AppProxyProvider (服务器/分组)                     │
│  ├── ConnectionProvider (连接状态)                      │
│  └── SettingsProvider (应用设置)                        │
│            ↓                                              │
│  Data Model Layer (Models)                               │
│  ├── ProxyServer                                         │
│  ├── ProxyGroup                                          │
│  └── ConnectionStats                                     │
│                                                           │
└─────────────────────────────────────────────────────────┘
```

---

## 🎯 关键类和方法

### AppProxyProvider 关键方法
```dart
// 服务器操作
void addServer(ProxyServer server)
void updateServer(String serverId, ProxyServer newServer)
void deleteServer(String serverId)
void duplicateServer(String serverId)

// 分组操作
void addGroup(String name, {String? remarks})
void updateGroup(String groupId, String newName, {String? remarks})
void deleteGroup(String groupId)

// 查询操作
ProxyGroup? getGroup(String groupId)
List<ProxyServer> getServersByGroup(String groupId)
List<ProxyServer> searchServers(String query)
```

### ConnectionProvider 关键方法
```dart
Future<void> connectToServer(String serverId, String serverName, String serverAddress)
Future<void> disconnectServer()
String formatSpeed(double bytesPerSecond)
String formatBytes(int bytes)
```

### SettingsProvider 关键方法
```dart
void setAutoConnect(bool value)
void setStartOnBoot(bool value)
void setDarkMode(bool value)
void setLanguage(String value)
void setLogLevel(int value)
```

---

## 📊 项目统计

### 代码行数
- Dart 源代码: ~2000+ 行
- 配置文件: ~100 行
- 文档: ~1000+ 行

### 文件数量
- Dart 文件: 13 个
- 配置文件: 3 个
- 文档文件: 5 个

### 第三方依赖
- 生产依赖: 4 个
- 开发依赖: 1 个

---

## 🚀 快速命令

### 开发
```bash
cd /home/zara/文档/rapture

# 获取依赖
flutter pub get

# 开发模式运行
flutter run -d web

# 代码分析
flutter analyze

# 格式化代码
flutter format lib/
```

### 构建
```bash
# Web 构建
flutter build web --release

# Android APK
flutter build apk --release

# iOS
flutter build ios --release
```

---

## 📖 API 文档快速查询

### 如何添加新服务器？
查看: `lib/screens/servers_screen.dart` - `_showAddServerDialog` 方法

### 如何添加新分组？
查看: `lib/screens/groups_screen.dart` - `_showAddGroupDialog` 方法

### 如何处理连接？
查看: `lib/providers/connection_provider.dart` - `connectToServer` 方法

### 如何显示流量统计？
查看: `lib/screens/servers_screen.dart` - Connection Status Card 部分

---

## 🎨 UI 组件层级

```
MaterialApp
└── NavigationBar
    ├── ServersScreen
    │   ├── ConnectionStatusCard
    │   ├── SearchBar
    │   ├── FilterChip (Groups)
    │   └── ListView<ServerListItem>
    │
    ├── GroupsScreen
    │   └── ListView<GroupItem>
    │
    ├── LogsScreen
    │   └── ListView<LogCard>
    │
    └── SettingsScreen
        ├── SwitchListTile (Settings)
        ├── DropdownButton (Selectors)
        └── ElevatedButton (Actions)
```

---

## 🔗 相关链接

- **Flutter 官方**: https://flutter.dev
- **Provider 包**: https://pub.dev/packages/provider
- **Pub.dev**: https://pub.dev
- **V2Ray 项目**: https://github.com/v2fly/v2ray-core
- **v2rayN 项目**: https://github.com/2dust/v2rayN

---

## ✅ 检查清单

- [x] 项目初始化
- [x] 所有屏幕实现
- [x] 所有 Widget 实现
- [x] 状态管理完成
- [x] 数据模型定义
- [x] 编译无误
- [x] 文档完整
- [ ] 原生代理集成（待开发）
- [ ] 真实 API 连接（待开发）

---

**最后更新**: 2025年11月28日  
**项目状态**: ✅ 可编译、可运行  
**版本**: 1.0.0  

---
