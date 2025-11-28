import 'package:flutter/material.dart';

class LogsScreen extends StatefulWidget {
  const LogsScreen({Key? key}) : super(key: key);

  @override
  State<LogsScreen> createState() => _LogsScreenState();
}

class _LogsScreenState extends State<LogsScreen> {
  final List<LogEntry> _logs = [];

  @override
  void initState() {
    super.initState();
    _generateSampleLogs();
  }

  void _generateSampleLogs() {
    _logs.addAll([
      LogEntry(
        timestamp: DateTime.now().subtract(const Duration(hours: 2)),
        level: 'INFO',
        message: '应用启动成功',
      ),
      LogEntry(
        timestamp: DateTime.now().subtract(const Duration(hours: 1, minutes: 30)),
        level: 'INFO',
        message: '已连接到服务器 JP-Tokyo',
      ),
      LogEntry(
        timestamp: DateTime.now().subtract(const Duration(hours: 1, minutes: 15)),
        level: 'DEBUG',
        message: '连接已建立，开始数据传输',
      ),
      LogEntry(
        timestamp: DateTime.now().subtract(const Duration(minutes: 45)),
        level: 'INFO',
        message: '下载速度: 10.5 MB/s',
      ),
      LogEntry(
        timestamp: DateTime.now().subtract(const Duration(minutes: 30)),
        level: 'INFO',
        message: '上传速度: 5.2 MB/s',
      ),
      LogEntry(
        timestamp: DateTime.now().subtract(const Duration(minutes: 15)),
        level: 'WARN',
        message: '连接延迟增加: 150ms',
      ),
      LogEntry(
        timestamp: DateTime.now().subtract(const Duration(minutes: 5)),
        level: 'INFO',
        message: '已断开连接',
      ),
    ]);
  }

  Color _getLevelColor(String level) {
    switch (level) {
      case 'DEBUG':
        return Colors.grey;
      case 'INFO':
        return Colors.blue;
      case 'WARN':
        return Colors.orange;
      case 'ERROR':
        return Colors.red;
      default:
        return Colors.black;
    }
  }

  Color _getLevelBackgroundColor(BuildContext context, String level) {
    switch (level) {
      case 'DEBUG':
        return Colors.grey.withValues(alpha: 0.2);
      case 'INFO':
        return Colors.blue.withValues(alpha: 0.2);
      case 'WARN':
        return Colors.orange.withValues(alpha: 0.2);
      case 'ERROR':
        return Colors.red.withValues(alpha: 0.2);
      default:
        return Theme.of(context).colorScheme.surfaceContainerHighest;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Expanded(
                child: FilledButton.icon(
                  onPressed: () {
                    setState(() {
                      _logs.clear();
                    });
                  },
                  icon: const Icon(Icons.delete_outline),
                  label: const Text('清空日志'),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: _logs.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.description,
                        size: 64,
                        color: Colors.grey.shade300,
                      ),
                      const SizedBox(height: 16),
                      const Text('暂无日志'),
                    ],
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(8),
                  itemCount: _logs.length,
                  itemBuilder: (context, index) {
                    final log = _logs[_logs.length - 1 - index]; // Reverse order
                    return Card(
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                        side: BorderSide(
                          color: Theme.of(context).colorScheme.outline,
                        ),
                      ),
                      color: _getLevelBackgroundColor(context, log.level),
                      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: _getLevelColor(log.level),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                log.level,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 10,
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    log.message,
                                    style: Theme.of(context).textTheme.bodyMedium,
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    _formatTime(log.timestamp),
                                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                      color: Colors.grey,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }

  String _formatTime(DateTime time) {
    final now = DateTime.now();
    final difference = now.difference(time);

    if (difference.inMinutes < 1) {
      return '刚刚';
    } else if (difference.inHours < 1) {
      return '${difference.inMinutes}分钟前';
    } else if (difference.inDays < 1) {
      return '${difference.inHours}小时前';
    } else {
      return '${difference.inDays}天前';
    }
  }
}

class LogEntry {
  final DateTime timestamp;
  final String level;
  final String message;

  LogEntry({
    required this.timestamp,
    required this.level,
    required this.message,
  });
}
