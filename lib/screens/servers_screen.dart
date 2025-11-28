import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';
import '../models/proxy_models.dart';
import '../providers/proxy_provider.dart';
import '../providers/connection_provider.dart';
import '../widgets/server_list_item.dart';
import '../widgets/add_server_dialog.dart';

class ServersScreen extends StatefulWidget {
  const ServersScreen({Key? key}) : super(key: key);

  @override
  State<ServersScreen> createState() => _ServersScreenState();
}

class _ServersScreenState extends State<ServersScreen> {
  String? _selectedGroupId;
  String _searchQuery = '';

  @override
  Widget build(BuildContext context) {
    final proxyProvider = context.read<AppProxyProvider>();
    return Consumer2<AppProxyProvider, ConnectionProvider>(
      builder: (context, proxyProvider, connectionProvider, __) {
        final groups = proxyProvider.groups;
        _selectedGroupId ??= groups.isNotEmpty ? groups.first.id : null;

        final currentGroup = _selectedGroupId != null 
            ? proxyProvider.getGroup(_selectedGroupId!) 
            : null;

        final servers = _selectedGroupId != null
            ? proxyProvider.getServersByGroup(_selectedGroupId!)
            : [];

        final filteredServers = _searchQuery.isEmpty
            ? servers
            : proxyProvider.searchServers(_searchQuery)
                .where((s) => s.groupId == _selectedGroupId)
                .toList();

        return Scaffold(
          body: Column(
            children: [
            // Connection Status Card
            Container(
              margin: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                gradient: connectionProvider.currentStats.isConnected
                    ? LinearGradient(
                        colors: [
                          const Color(0xFF0066FF).withValues(alpha: 0.1),
                          const Color(0xFF0066FF).withValues(alpha: 0.05),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      )
                    : LinearGradient(
                        colors: [
                          Colors.grey.withValues(alpha: 0.05),
                          Colors.grey.withValues(alpha: 0.02),
                        ],
                      ),
                border: Border.all(
                  color: connectionProvider.currentStats.isConnected
                      ? const Color(0xFF0066FF).withValues(alpha: 0.3)
                      : Colors.grey.withValues(alpha: 0.2),
                  width: 1.5,
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 12,
                          height: 12,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: connectionProvider.currentStats.isConnected
                                ? const Color(0xFF00C853)
                                : Colors.grey,
                            boxShadow: [
                              if (connectionProvider.currentStats.isConnected)
                                BoxShadow(
                                  color: const Color(0xFF00C853)
                                      .withValues(alpha: 0.5),
                                  blurRadius: 8,
                                  spreadRadius: 2,
                                ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                connectionProvider.currentStats.isConnected
                                    ? '已连接'
                                    : '未连接',
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                              if (connectionProvider.currentStats.isConnected)
                                Text(
                                  connectionProvider.currentStats.currentServerName ?? '未知',
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                            ],
                          ),
                        ),
                        FilledButton.tonalIcon(
                          onPressed: () {
                            if (connectionProvider.currentStats.isConnected) {
                              connectionProvider.disconnectServer();
                            }
                          },
                          icon: Icon(
                            connectionProvider.currentStats.isConnected
                                ? Icons.power_settings_new
                                : Icons.power_settings_new,
                          ),
                          label: Text(
                            connectionProvider.currentStats.isConnected
                                ? '断开'
                                : '连接',
                          ),
                        ),
                      ],
                    ),
                    if (connectionProvider.currentStats.isConnected) ...[
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Column(
                            children: [
                              Text(
                                '↓ 下载',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                connectionProvider.formatSpeed(
                                  connectionProvider.currentStats.downloadSpeed,
                                ),
                                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          Column(
                            children: [
                              Text(
                                '↑ 上传',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                connectionProvider.formatSpeed(
                                  connectionProvider.currentStats.uploadSpeed,
                                ),
                                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          Column(
                            children: [
                              Text(
                                '总计',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${connectionProvider.formatBytes(connectionProvider.currentStats.totalDownload)}',
                                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ),

            // Search bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: SearchBar(
                hintText: '搜索服务器...',
                onChanged: (value) {
                  setState(() {
                    _searchQuery = value;
                  });
                },
                leading: const Padding(
                  padding: EdgeInsets.only(left: 8),
                  child: Icon(Icons.search),
                ),
              ),
            ),

            const SizedBox(height: 12),

            // Group tabs
            SizedBox(
              height: 50,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 8),
                itemCount: groups.length,
                itemBuilder: (context, index) {
                  final group = groups[index];
                  final isSelected = group.id == _selectedGroupId;
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: FilterChip(
                      label: Text(group.name),
                      selected: isSelected,
                      side: BorderSide(
                        color: isSelected
                            ? Theme.of(context).colorScheme.primary
                            : Theme.of(context).colorScheme.outline,
                      ),
                      backgroundColor: isSelected
                          ? Theme.of(context).colorScheme.primaryContainer
                          : Colors.transparent,
                      labelStyle: TextStyle(
                        color: isSelected
                            ? Theme.of(context).colorScheme.onPrimaryContainer
                            : Theme.of(context).colorScheme.onSurface,
                      ),
                      onSelected: (selected) {
                        setState(() {
                          _selectedGroupId = group.id;
                          _searchQuery = '';
                        });
                      },
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 8),

            // Servers list
            Expanded(
              child: filteredServers.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.storage,
                            size: 64,
                            color: Colors.grey.shade300,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            _searchQuery.isEmpty ? '暂无服务器' : '未找到匹配的服务器',
                            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      itemCount: filteredServers.length,
                      itemBuilder: (context, index) {
                        final server = filteredServers[index];
                        final isSelected = connectionProvider.selectedServerId == server.id;
                        return ServerListItem(
                          server: server,
                          isSelected: isSelected,
                          onConnect: () {
                            connectionProvider.connectToServer(
                              server.id,
                              server.name,
                              server.serverAddress,
                            );
                          },
                          onEdit: () {
                            _showEditServerDialog(context, proxyProvider, server);
                          },
                          onDelete: () {
                            proxyProvider.deleteServer(server.id);
                          },
                          onDuplicate: () {
                            proxyProvider.duplicateServer(server.id);
                          },
                        );
                      },
                    ),
            ),
          ],
        ),
          floatingActionButton: FloatingActionButton(
            onPressed: () => _showAddServerDialog(context, proxyProvider),
            tooltip: '添加服务器',
            child: const Icon(Icons.add),
          ),
        );
      },
    );
  }

  void _showAddServerDialog(BuildContext context, AppProxyProvider provider) {
    showDialog(
      context: context,
      builder: (context) => AddServerDialog(
        onSave: (name, address, port, protocol, groupId, data) {
          final newServer = ProxyServer(
            id: const Uuid().v4(),
            name: name,
            serverAddress: address,
            serverPort: port,
            protocol: protocol,
            uuid: data['uuid'],
            password: data['password'],
            host: data['host'],
            path: data['path'],
            sni: data['sni'],
            tls: true,
            groupId: groupId,
            createdAt: DateTime.now(),
          );
          provider.addServer(newServer);
        },
      ),
    );
  }

  void _showEditServerDialog(BuildContext context, AppProxyProvider provider, ProxyServer server) {
    showDialog(
      context: context,
      builder: (context) => AddServerDialog(
        editingServer: server,
        onSave: (name, address, port, protocol, groupId, data) {
          final updatedServer = server.copyWith(
            name: name,
            serverAddress: address,
            serverPort: port,
            protocol: protocol,
            groupId: groupId,
            updatedAt: DateTime.now(),
          );
          provider.updateServer(server.id, updatedServer);
        },
      ),
    );
  }
}
