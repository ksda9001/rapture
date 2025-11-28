# 快速演示指南

这是一个类似 v2rayN 的 Flutter 跨平台代理客户端应用。

## 🚀 一分钟快速开始

### 1. 克隆或进入项目目录
```bash
cd /home/zara/文档/rapture
```

### 2. 获取依赖
```bash
flutter pub get
```

### 3. 运行应用

**Web 版本（推荐用于演示）：**
```bash
flutter run -d web -v
```

**或在真实设备上运行：**
```bash
# Android 设备
flutter run -d android

# iOS 设备
flutter run -d ios

# 连接的 Linux 桌面
flutter run -d linux
```

## 📱 应用界面预览

### 主要页面

#### 1️⃣ 服务器列表 (Home)
```
┌─────────────────────────────┐
│ V2Ray 客户端              │
├─────────────────────────────┤
│ [●] 已连接                   │
│    服务器名称               │
│    [连接/断开] 按钮         │
│                             │
│ ↓ 下载  ↑ 上传   总计        │
│ 10MB/s  5MB/s   1.5GB      │
├─────────────────────────────┤
│ [搜索]                       │
│ [未分组] [工作] [日常]      │
├─────────────────────────────┤
│ ┌─────────────────────────┐ │
│ │ 🔤 服务器名称           │ │
│ │ 192.168.1.1:443         │ │
│ │ 协议: VMess (TLS)       │ │
│ │ [编辑] [复制] [删除] [连接]│
│ └─────────────────────────┘ │
│ ┌─────────────────────────┐ │
│ │ 🔤 其他服务器          │ │
│ │ 192.168.1.2:443         │ │
│ │ 协议: VLESS (TLS)       │ │
│ │ [编辑] [复制] [删除] [连接]│
│ └─────────────────────────┘ │
│          [➕ 添加]           │
└─────────────────────────────┘
```

#### 2️⃣ 分组管理
```
┌─────────────────────────────┐
│ 分组管理                      │
├─────────────────────────────┤
│ [新建分组]                   │
├─────────────────────────────┤
│ ┌─────────────────────────┐ │
│ │ 📁 未分组       5 个服务器 │
│ │ [菜单: 编辑/删除]       │
│ └─────────────────────────┘ │
│ ┌─────────────────────────┐ │
│ │ 📁 工作         3 个服务器 │
│ │ [菜单: 编辑/删除]       │
│ └─────────────────────────┘ │
│ ┌─────────────────────────┐ │
│ │ 📁 日常         2 个服务器 │
│ │ [菜单: 编辑/删除]       │
│ └─────────────────────────┘ │
└─────────────────────────────┘
```

#### 3️⃣ 日志查看
```
┌─────────────────────────────┐
│ 日志                          │
├─────────────────────────────┤
│ [清空日志]                   │
├─────────────────────────────┤
│ ┌─────────────────────────┐ │
│ │ [INFO] 应用启动成功      │
│ │ 2小时前                   │
│ └─────────────────────────┘ │
│ ┌─────────────────────────┐ │
│ │ [INFO] 已连接到服务器    │
│ │ 2小时前                   │
│ └─────────────────────────┘ │
│ ┌─────────────────────────┐ │
│ │ [WARN] 连接延迟增加      │
│ │ 15分钟前                  │
│ └─────────────────────────┘ │
└─────────────────────────────┘
```

#### 4️⃣ 设置页面
```
┌─────────────────────────────┐
│ 设置                          │
├─────────────────────────────┤
│ 连接设置                      │
│ ☑ 自动连接                   │
│ ☐ 开机自启                   │
├─────────────────────────────┤
│ 应用设置                      │
│ ☐ 深色模式                   │
│ 语言: 简体中文               │
├─────────────────────────────┤
│ 高级设置                      │
│ 日志级别: [信息 ▼]          │
├─────────────────────────────┤
│ 关于                          │
│ 应用版本: 1.0.0             │
│ [检查更新] [开源许可证]      │
├─────────────────────────────┤
│ [导入配置] [导出配置]        │
└─────────────────────────────┘
```

## ✨ 核心功能演示

### 1. 添加新服务器
1. 点击右下角 **➕** 按钮
2. 填写表单：
   - **服务器名称**: 输入自定义名称（如 "JP-Tokyo"）
   - **协议**: 选择 VMess/VLESS/Shadowsocks/Trojan
   - **服务器地址**: 输入 IP 或域名
   - **端口**: 输入端口号（如 443）
   - **UUID/密码**: 根据协议选择
   - **分组**: 选择所属分组
3. 点击 **保存**

### 2. 连接服务器
1. 在服务器列表中找到目标服务器
2. 点击 **连接** 按钮
3. 顶部卡片显示：
   - 连接状态（已连接/未连接）
   - 实时下载速度
   - 实时上传速度
   - 总流量使用

### 3. 管理分组
1. 进入 **分组** 标签
2. 点击 **新建分组** 创建新分组
3. 可编辑或删除分组（默认分组"未分组"无法删除）
4. 新服务器可指定所属分组

### 4. 搜索功能
- 在服务器列表搜索框输入
- 支持按服务器名称、地址、协议搜索
- 实时过滤结果

## 🎯 代码示例

### 添加一个新服务器（代码示例）
```dart
// providers/proxy_provider.dart 中的 AppProxyProvider 类
void addServer(ProxyServer server) {
  _servers.add(server);
  notifyListeners();
}

// 使用示例：
final newServer = ProxyServer(
  id: const Uuid().v4(),
  name: '日本服务器',
  serverAddress: 'jp.example.com',
  serverPort: 443,
  protocol: 'vmess',
  uuid: 'xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx',
  tls: true,
  groupId: groupId,
  createdAt: DateTime.now(),
);

proxyProvider.addServer(newServer);
```

### 连接到服务器（代码示例）
```dart
// providers/connection_provider.dart 中的 ConnectionProvider 类
Future<void> connectToServer(
  String serverId, 
  String serverName, 
  String serverAddress
) async {
  _selectedServerId = serverId;
  _currentStats = ConnectionStats(
    isConnected: true,
    currentServerName: serverName,
    currentServerAddress: serverAddress,
    connectedAt: DateTime.now(),
  );
  notifyListeners();
  // 模拟流量统计更新
  _updateStatsSimulation();
}
```

## 📊 UI 组件说明

### 主要 Widget
```
MyApp (MaterialApp)
└── HomeScreen (导航栏 + 页面切换)
    ├── ServersScreen
    │   ├── ConnectionStatusCard (连接状态卡片)
    │   ├── SearchBar (搜索框)
    │   ├── FilterChips (分组过滤)
    │   └── ServerListItem (服务器列表项) ×N
    │
    ├── GroupsScreen
    │   └── GroupItem (分组列表项) ×N
    │
    ├── LogsScreen
    │   └── LogEntry (日志条目) ×N
    │
    └── SettingsScreen
        └── SettingsTile (设置项)
```

## 🔧 调试技巧

### 查看详细日志
```bash
flutter run -v
```

### 清理并重新构建
```bash
flutter clean
flutter pub get
flutter run
```

### 热重载（修改代码后）
在运行中的应用中按 `r` 热重载，`R` 热重启

### 性能分析
```bash
flutter run --profile
```

## 🎨 自定义主题

编辑 `lib/main.dart` 中的 `ThemeData` 来自定义颜色、字体等：

```dart
theme: ThemeData(
  primarySwatch: Colors.blue,  // 改为其他颜色
  useMaterial3: true,           // 启用 Material 3
  brightness: Brightness.light,
),
```

## 📦 构建发行版

### Web 构建
```bash
flutter build web --release
# 输出目录: build/web/
# 可上传到任何静态服务器托管
```

### Android APK 构建
```bash
flutter build apk --release
# 输出: build/app/outputs/flutter-apk/app-release.apk
```

### iOS 构建
```bash
flutter build ios --release
# 需要 Xcode 和开发者账户
```

## 🐛 常见问题

### Q: 运行时报错"没有可用设备"
A: 需要连接 Android 模拟器、iOS 模拟器或真实设备。或者用 Web 版本：
```bash
flutter run -d web
```

### Q: 编译失败
A: 尝试清理和重新获取依赖：
```bash
flutter clean
flutter pub get
flutter analyze
```

### Q: 如何修改应用名称或 ID?
A: 
- Android: 编辑 `android/app/src/main/AndroidManifest.xml`
- iOS: 编辑 `ios/Runner/Info.plist`

## 📞 技术支持

- Flutter 官方文档: https://flutter.dev
- Provider 文档: https://pub.dev/packages/provider
- Stack Overflow: 标签 #flutter

## 🎓 学习路径

1. **基础** - 学习 Dart 语言和 Flutter Widget
2. **状态管理** - 理解 Provider 模式
3. **API 集成** - 添加真实的 V2Ray 核心
4. **打包发布** - 构建和发布应用

---

祝你使用愉快！🚀
