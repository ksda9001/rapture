class ProxyServer {
  final String id;
  final String name;
  final String serverAddress;
  final int serverPort;
  final String protocol; // vmess, vless, ss, trojan
  final String? method;
  final String? password;
  final String? encryption;
  final String? uuid;
  final int? alterID;
  final String? transport;
  final String? host;
  final String? path;
  final String? sni;
  final bool tls;
  final String? tlsVersion;
  final String groupId;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final Map<String, dynamic>? extra;

  ProxyServer({
    required this.id,
    required this.name,
    required this.serverAddress,
    required this.serverPort,
    required this.protocol,
    this.method,
    this.password,
    this.encryption,
    this.uuid,
    this.alterID,
    this.transport,
    this.host,
    this.path,
    this.sni,
    required this.tls,
    this.tlsVersion,
    required this.groupId,
    required this.createdAt,
    this.updatedAt,
    this.extra,
  });

  ProxyServer copyWith({
    String? id,
    String? name,
    String? serverAddress,
    int? serverPort,
    String? protocol,
    String? method,
    String? password,
    String? encryption,
    String? uuid,
    int? alterID,
    String? transport,
    String? host,
    String? path,
    String? sni,
    bool? tls,
    String? tlsVersion,
    String? groupId,
    DateTime? createdAt,
    DateTime? updatedAt,
    Map<String, dynamic>? extra,
  }) {
    return ProxyServer(
      id: id ?? this.id,
      name: name ?? this.name,
      serverAddress: serverAddress ?? this.serverAddress,
      serverPort: serverPort ?? this.serverPort,
      protocol: protocol ?? this.protocol,
      method: method ?? this.method,
      password: password ?? this.password,
      encryption: encryption ?? this.encryption,
      uuid: uuid ?? this.uuid,
      alterID: alterID ?? this.alterID,
      transport: transport ?? this.transport,
      host: host ?? this.host,
      path: path ?? this.path,
      sni: sni ?? this.sni,
      tls: tls ?? this.tls,
      tlsVersion: tlsVersion ?? this.tlsVersion,
      groupId: groupId ?? this.groupId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      extra: extra ?? this.extra,
    );
  }
}

class ProxyGroup {
  final String id;
  final String name;
  final String? remarks;
  final DateTime createdAt;
  final DateTime? updatedAt;

  ProxyGroup({
    required this.id,
    required this.name,
    this.remarks,
    required this.createdAt,
    this.updatedAt,
  });
}

class ConnectionStats {
  final bool isConnected;
  final String? currentServerName;
  final String? currentServerAddress;
  final Duration? uptime;
  final double uploadSpeed; // bytes/s
  final double downloadSpeed; // bytes/s
  final int totalUpload; // bytes
  final int totalDownload; // bytes
  final DateTime? connectedAt;

  ConnectionStats({
    required this.isConnected,
    this.currentServerName,
    this.currentServerAddress,
    this.uptime,
    this.uploadSpeed = 0,
    this.downloadSpeed = 0,
    this.totalUpload = 0,
    this.totalDownload = 0,
    this.connectedAt,
  });
}
