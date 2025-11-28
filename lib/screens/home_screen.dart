import 'package:flutter/material.dart';
import 'servers_screen.dart';
import 'groups_screen.dart';
import 'logs_screen.dart';
import 'settings_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const ServersScreen(),
    const GroupsScreen(),
    const LogsScreen(),
    const SettingsScreen(),
  ];

  final List<String> _titles = [
    'V2Ray 客户端',
    '分组管理',
    '日志',
    '设置',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_titles[_selectedIndex]),
        elevation: 1,
        shadowColor: Colors.black12,
      ),
      body: _screens[_selectedIndex],
      bottomNavigationBar: NavigationBar(
        onDestinationSelected: (int index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        selectedIndex: _selectedIndex,
        destinations: const <NavigationDestination>[
          NavigationDestination(
            icon: Icon(Icons.storage),
            label: '服务器',
          ),
          NavigationDestination(
            icon: Icon(Icons.folder_outlined),
            label: '分组',
          ),
          NavigationDestination(
            icon: Icon(Icons.description),
            label: '日志',
          ),
          NavigationDestination(
            icon: Icon(Icons.settings),
            label: '设置',
          ),
        ],
      ),
    );
  }
}
