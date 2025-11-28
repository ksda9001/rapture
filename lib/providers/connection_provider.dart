import 'package:flutter/foundation.dart';
import '../models/proxy_models.dart';

class ConnectionProvider extends ChangeNotifier {
  ConnectionStats _currentStats = ConnectionStats(
    isConnected: false,
    uploadSpeed: 0,
    downloadSpeed: 0,
    totalUpload: 0,
    totalDownload: 0,
  );
  
  String? _selectedServerId;
  final Map<String, ConnectionStats> _statsHistory = {};

  ConnectionStats get currentStats => _currentStats;
  String? get selectedServerId => _selectedServerId;

  Future<void> connectToServer(String serverId, String serverName, String serverAddress) async {
    try {
      // Simulate connection
      await Future.delayed(const Duration(seconds: 1));
      
      _selectedServerId = serverId;
      _currentStats = ConnectionStats(
        isConnected: true,
        currentServerName: serverName,
        currentServerAddress: serverAddress,
        uptime: const Duration(),
        uploadSpeed: 0,
        downloadSpeed: 0,
        totalUpload: 0,
        totalDownload: 0,
        connectedAt: DateTime.now(),
      );
      
      _statsHistory[serverId] = _currentStats;
      notifyListeners();
      
      // Simulate stats updates
      _updateStatsSimulation();
    } catch (e) {
      rethrow;
    }
  }

  void _updateStatsSimulation() {
    // Simulate periodic stats updates
    Future.delayed(const Duration(seconds: 1), () {
      if (_currentStats.isConnected) {
        final uptime = DateTime.now().difference(_currentStats.connectedAt ?? DateTime.now());
        final downloadSpeed = (100 + (DateTime.now().microsecond % 100)).toDouble() * 1024; // bytes/s
        final uploadSpeed = (50 + (DateTime.now().microsecond % 50)).toDouble() * 1024; // bytes/s
        
        _currentStats = ConnectionStats(
          isConnected: true,
          currentServerName: _currentStats.currentServerName,
          currentServerAddress: _currentStats.currentServerAddress,
          uptime: uptime,
          uploadSpeed: uploadSpeed,
          downloadSpeed: downloadSpeed,
          totalUpload: _currentStats.totalUpload + (uploadSpeed.toInt()),
          totalDownload: _currentStats.totalDownload + (downloadSpeed.toInt()),
          connectedAt: _currentStats.connectedAt,
        );
        notifyListeners();
        _updateStatsSimulation();
      }
    });
  }

  Future<void> disconnectServer() async {
    _selectedServerId = null;
    _currentStats = ConnectionStats(
      isConnected: false,
      uploadSpeed: 0,
      downloadSpeed: 0,
      totalUpload: 0,
      totalDownload: 0,
    );
    notifyListeners();
  }

  String formatSpeed(double bytesPerSecond) {
    if (bytesPerSecond < 1024) {
      return '${bytesPerSecond.toStringAsFixed(2)} B/s';
    } else if (bytesPerSecond < 1024 * 1024) {
      return '${(bytesPerSecond / 1024).toStringAsFixed(2)} KB/s';
    } else {
      return '${(bytesPerSecond / 1024 / 1024).toStringAsFixed(2)} MB/s';
    }
  }

  String formatBytes(int bytes) {
    if (bytes < 1024) {
      return '$bytes B';
    } else if (bytes < 1024 * 1024) {
      return '${(bytes / 1024).toStringAsFixed(2)} KB';
    } else if (bytes < 1024 * 1024 * 1024) {
      return '${(bytes / 1024 / 1024).toStringAsFixed(2)} MB';
    } else {
      return '${(bytes / 1024 / 1024 / 1024).toStringAsFixed(2)} GB';
    }
  }
}
