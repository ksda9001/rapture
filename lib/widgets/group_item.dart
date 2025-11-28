import 'package:flutter/material.dart';
import '../models/proxy_models.dart';

class GroupItem extends StatelessWidget {
  final ProxyGroup group;
  final int serverCount;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const GroupItem({
    Key? key,
    required this.group,
    required this.serverCount,
    required this.onEdit,
    required this.onDelete,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: ListTile(
        leading: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.blue.withValues(alpha: 0.2),
          ),
          child: const Center(
            child: Icon(Icons.folder, color: Colors.blue),
          ),
        ),
        title: Text(group.name),
        subtitle: Text('$serverCount 个服务器'),
        trailing: PopupMenuButton<String>(
          onSelected: (value) {
            if (value == 'edit') {
              onEdit();
            } else if (value == 'delete') {
              onDelete();
            }
          },
          itemBuilder: (context) => [
            const PopupMenuItem(value: 'edit', child: Text('编辑')),
            const PopupMenuItem(value: 'delete', child: Text('删除')),
          ],
        ),
      ),
    );
  }
}
