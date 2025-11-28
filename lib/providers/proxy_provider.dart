import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';
import '../models/proxy_models.dart';

class AppProxyProvider extends ChangeNotifier {
  final List<ProxyServer> _servers = [];
  final List<ProxyGroup> _groups = [];
  late ProxyGroup _defaultGroup;

  List<ProxyServer> get servers => _servers;
  List<ProxyGroup> get groups => _groups;

  AppProxyProvider() {
    _initializeDefaultGroup();
  }

  void _initializeDefaultGroup() {
    _defaultGroup = ProxyGroup(
      id: const Uuid().v4(),
      name: '未分组',
      remarks: '默认分组',
      createdAt: DateTime.now(),
    );
    _groups.add(_defaultGroup);
  }

  void addGroup(String name, {String? remarks}) {
    final group = ProxyGroup(
      id: const Uuid().v4(),
      name: name,
      remarks: remarks,
      createdAt: DateTime.now(),
    );
    _groups.add(group);
    notifyListeners();
  }

  void updateGroup(String groupId, String newName, {String? remarks}) {
    final index = _groups.indexWhere((g) => g.id == groupId);
    if (index != -1) {
      final group = _groups[index];
      _groups[index] = ProxyGroup(
        id: group.id,
        name: newName,
        remarks: remarks,
        createdAt: group.createdAt,
        updatedAt: DateTime.now(),
      );
      notifyListeners();
    }
  }

  void deleteGroup(String groupId) {
    if (groupId != _defaultGroup.id) {
      for (var server in _servers.where((s) => s.groupId == groupId)) {
        final index = _servers.indexOf(server);
        _servers[index] = server.copyWith(groupId: _defaultGroup.id);
      }
      _groups.removeWhere((g) => g.id == groupId);
      notifyListeners();
    }
  }

  ProxyGroup? getGroup(String groupId) {
    try {
      return _groups.firstWhere((g) => g.id == groupId);
    } catch (_) {
      return null;
    }
  }

  List<ProxyServer> getServersByGroup(String groupId) {
    return _servers.where((s) => s.groupId == groupId).toList();
  }

  void addServer(ProxyServer server) {
    _servers.add(server);
    notifyListeners();
  }

  void updateServer(String serverId, ProxyServer newServer) {
    final index = _servers.indexWhere((s) => s.id == serverId);
    if (index != -1) {
      _servers[index] = newServer;
      notifyListeners();
    }
  }

  void deleteServer(String serverId) {
    _servers.removeWhere((s) => s.id == serverId);
    notifyListeners();
  }

  void duplicateServer(String serverId) {
    final index = _servers.indexWhere((s) => s.id == serverId);
    if (index != -1) {
      final server = _servers[index];
      final newServer = ProxyServer(
        id: const Uuid().v4(),
        name: '${server.name} (副本)',
        serverAddress: server.serverAddress,
        serverPort: server.serverPort,
        protocol: server.protocol,
        method: server.method,
        password: server.password,
        encryption: server.encryption,
        uuid: server.uuid,
        alterID: server.alterID,
        transport: server.transport,
        host: server.host,
        path: server.path,
        sni: server.sni,
        tls: server.tls,
        tlsVersion: server.tlsVersion,
        groupId: server.groupId,
        createdAt: DateTime.now(),
        extra: server.extra,
      );
      _servers.add(newServer);
      notifyListeners();
    }
  }

  List<ProxyServer> searchServers(String query) {
    if (query.isEmpty) return _servers;
    final lowerQuery = query.toLowerCase();
    return _servers
        .where((s) =>
            s.name.toLowerCase().contains(lowerQuery) ||
            s.serverAddress.toLowerCase().contains(lowerQuery) ||
            s.protocol.toLowerCase().contains(lowerQuery))
        .toList();
  }
}
