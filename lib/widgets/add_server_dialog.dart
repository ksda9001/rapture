import 'package:flutter/material.dart';
import '../models/proxy_models.dart';
import '../providers/proxy_provider.dart';
import 'package:provider/provider.dart';

typedef OnServerSave = void Function(
  String name,
  String address,
  int port,
  String protocol,
  String groupId,
  Map<String, dynamic> data,
);

class AddServerDialog extends StatefulWidget {
  final OnServerSave onSave;
  final ProxyServer? editingServer;

  const AddServerDialog({
    Key? key,
    required this.onSave,
    this.editingServer,
  }) : super(key: key);

  @override
  State<AddServerDialog> createState() => _AddServerDialogState();
}

class _AddServerDialogState extends State<AddServerDialog> {
  late TextEditingController _nameController;
  late TextEditingController _addressController;
  late TextEditingController _portController;
  late TextEditingController _uuidController;
  late TextEditingController _passwordController;
  late TextEditingController _hostController;
  late TextEditingController _pathController;
  late TextEditingController _sniController;

  String _selectedProtocol = 'vmess';
  String? _selectedGroupId;
  bool _enableTLS = true;
  int _currentStep = 0;

  @override
  void initState() {
    super.initState();
    final server = widget.editingServer;
    
    _nameController = TextEditingController(text: server?.name ?? '');
    _addressController = TextEditingController(text: server?.serverAddress ?? '');
    _portController = TextEditingController(text: server?.serverPort.toString() ?? '443');
    _uuidController = TextEditingController(text: server?.uuid ?? '');
    _passwordController = TextEditingController(text: server?.password ?? '');
    _hostController = TextEditingController(text: server?.host ?? '');
    _pathController = TextEditingController(text: server?.path ?? '');
    _sniController = TextEditingController(text: server?.sni ?? '');

    _selectedProtocol = server?.protocol ?? 'vmess';
    _enableTLS = server?.tls ?? true;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _addressController.dispose();
    _portController.dispose();
    _uuidController.dispose();
    _passwordController.dispose();
    _hostController.dispose();
    _pathController.dispose();
    _sniController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AppProxyProvider>(
      builder: (context, proxyProvider, _) {
        _selectedGroupId ??= proxyProvider.groups.isNotEmpty
            ? proxyProvider.groups.first.id
            : null;

        return AlertDialog(
          title: Text(widget.editingServer == null ? '添加服务器' : '编辑服务器'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Basic info
                TextField(
                  controller: _nameController,
                  decoration: InputDecoration(
                    labelText: '服务器名称',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    prefixIcon: const Icon(Icons.label),
                  ),
                ),
                const SizedBox(height: 12),
                
                // Protocol selector
                DropdownButtonFormField<String>(
                  value: _selectedProtocol,
                  decoration: InputDecoration(
                    labelText: '协议',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    prefixIcon: const Icon(Icons.security),
                  ),
                  items: const [
                    DropdownMenuItem(value: 'vmess', child: Text('VMess')),
                    DropdownMenuItem(value: 'vless', child: Text('VLESS')),
                    DropdownMenuItem(value: 'ss', child: Text('Shadowsocks')),
                    DropdownMenuItem(value: 'trojan', child: Text('Trojan')),
                  ],
                  onChanged: (value) {
                    setState(() {
                      _selectedProtocol = value ?? 'vmess';
                    });
                  },
                ),
                const SizedBox(height: 12),

                // Server address and port
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: TextField(
                        controller: _addressController,
                        decoration: InputDecoration(
                          labelText: '服务器地址',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: TextField(
                        controller: _portController,
                        decoration: InputDecoration(
                          labelText: '端口',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        keyboardType: TextInputType.number,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // UUID/Password
                if (_selectedProtocol == 'vmess' || _selectedProtocol == 'vless')
                  Column(
                    children: [
                      TextField(
                        controller: _uuidController,
                        decoration: InputDecoration(
                          labelText: 'UUID',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                    ],
                  ),

                if (_selectedProtocol == 'ss' || _selectedProtocol == 'trojan')
                  Column(
                    children: [
                      TextField(
                        controller: _passwordController,
                        decoration: InputDecoration(
                          labelText: '密码',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        obscureText: true,
                      ),
                      const SizedBox(height: 12),
                    ],
                  ),

                // Host and Path
                TextField(
                  controller: _hostController,
                  decoration: InputDecoration(
                    labelText: 'Host (可选)',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 12),

                TextField(
                  controller: _pathController,
                  decoration: InputDecoration(
                    labelText: 'Path (可选)',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 12),

                // TLS and SNI
                Row(
                  children: [
                    Expanded(
                      child: CheckboxListTile(
                        title: const Text('启用 TLS'),
                        value: _enableTLS,
                        onChanged: (value) {
                          setState(() {
                            _enableTLS = value ?? true;
                          });
                        },
                        contentPadding: EdgeInsets.zero,
                      ),
                    ),
                  ],
                ),
                if (_enableTLS)
                  Column(
                    children: [
                      const SizedBox(height: 8),
                      TextField(
                        controller: _sniController,
                        decoration: InputDecoration(
                          labelText: 'SNI (可选)',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ],
                  ),
                const SizedBox(height: 12),

                // Group selector
                DropdownButtonFormField<String>(
                  value: _selectedGroupId,
                  decoration: InputDecoration(
                    labelText: '分组',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    prefixIcon: const Icon(Icons.folder),
                  ),
                  items: proxyProvider.groups.map((group) {
                    return DropdownMenuItem(
                      value: group.id,
                      child: Text(group.name),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      _selectedGroupId = value;
                    });
                  },
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('取消'),
            ),
            FilledButton(
              onPressed: _validateAndSave,
              child: const Text('保存'),
            ),
          ],
        );
      },
    );
  }

  void _validateAndSave() {
    if (_nameController.text.isEmpty ||
        _addressController.text.isEmpty ||
        _portController.text.isEmpty ||
        _selectedGroupId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('请填写所有必填项')),
      );
      return;
    }

    final port = int.tryParse(_portController.text) ?? 443;

    widget.onSave(
      _nameController.text,
      _addressController.text,
      port,
      _selectedProtocol,
      _selectedGroupId!,
      {
        'uuid': _uuidController.text,
        'password': _passwordController.text,
        'host': _hostController.text,
        'path': _pathController.text,
        'sni': _sniController.text,
      },
    );

    Navigator.pop(context);
  }
}
