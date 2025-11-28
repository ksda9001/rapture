import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/settings_provider.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  @override
  Widget build(BuildContext context) {
    return Consumer<SettingsProvider>(
      builder: (context, settingsProvider, _) {
        return ListView(
          padding: const EdgeInsets.all(12),
          children: [
            // Connection Settings
            _buildSectionHeader(context, '连接设置'),
            Card(
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: BorderSide(
                  color: Theme.of(context).colorScheme.outline,
                ),
              ),
              child: Column(
                children: [
                  SwitchListTile(
                    title: const Text('自动连接'),
                    subtitle: const Text('应用启动时自动连接到上次使用的服务器'),
                    value: settingsProvider.autoConnect,
                    onChanged: (value) {
                      settingsProvider.setAutoConnect(value);
                    },
                  ),
                  const Divider(height: 0),
                  SwitchListTile(
                    title: const Text('开机自启'),
                    subtitle: const Text('系统启动时自动启动本应用'),
                    value: settingsProvider.startOnBoot,
                    onChanged: (value) {
                      settingsProvider.setStartOnBoot(value);
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // App Settings
            _buildSectionHeader(context, '应用设置'),
            Card(
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: BorderSide(
                  color: Theme.of(context).colorScheme.outline,
                ),
              ),
              child: Column(
                children: [
                  SwitchListTile(
                    title: const Text('深色模式'),
                    subtitle: const Text('使用深色主题'),
                    value: settingsProvider.darkMode,
                    onChanged: (value) {
                      settingsProvider.setDarkMode(value);
                    },
                  ),
                  const Divider(height: 0),
                  ListTile(
                    title: const Text('语言'),
                    subtitle: const Text('简体中文'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {},
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Advanced Settings
            _buildSectionHeader(context, '高级设置'),
            Card(
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: BorderSide(
                  color: Theme.of(context).colorScheme.outline,
                ),
              ),
              child: Column(
                children: [
                  ListTile(
                    title: const Text('日志级别'),
                    subtitle: const Text('调试 / 信息 / 警告 / 错误'),
                    trailing: DropdownButton<int>(
                      value: settingsProvider.logLevel,
                      items: const [
                        DropdownMenuItem(value: 0, child: Text('调试')),
                        DropdownMenuItem(value: 1, child: Text('信息')),
                        DropdownMenuItem(value: 2, child: Text('警告')),
                        DropdownMenuItem(value: 3, child: Text('错误')),
                      ],
                      onChanged: (value) {
                        if (value != null) {
                          settingsProvider.setLogLevel(value);
                        }
                      },
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // About
            _buildSectionHeader(context, '关于'),
            Card(
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: BorderSide(
                  color: Theme.of(context).colorScheme.outline,
                ),
              ),
              child: Column(
                children: [
                  ListTile(
                    title: const Text('应用版本'),
                    trailing: const Text('1.0.0'),
                  ),
                  const Divider(height: 0),
                  ListTile(
                    title: const Text('检查更新'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('已是最新版本')),
                      );
                    },
                  ),
                  const Divider(height: 0),
                  ListTile(
                    title: const Text('开源许可证'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {},
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Import/Export
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Row(
                children: [
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('导入配置功能开发中...')),
                        );
                      },
                      icon: const Icon(Icons.upload),
                      label: const Text('导入配置'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('导出配置功能开发中...')),
                        );
                      },
                      icon: const Icon(Icons.download),
                      label: const Text('导出配置'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 16, 8, 8),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.bold,
          color: Theme.of(context).primaryColor,
        ),
      ),
    );
  }
}
