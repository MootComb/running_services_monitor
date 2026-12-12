import 'package:running_services_monitor/models/network_connection_info.dart';

class NetworkConnectionParser {
  static final _tcpLine = RegExp(r'^\s*\d+:\s+([0-9A-Fa-f]{8,}):([0-9A-Fa-f]{4})\s+([0-9A-Fa-f]{8,}):([0-9A-Fa-f]{4})\s+(\S+)\s+\S+\s+\S+\s+\S+\s+uid\s+(\d+)\s+inode\s+(\d+)');

  static List<NetworkConnectionInfo> parseProcNetTcp(String output, String protocol) {
    final result = <NetworkConnectionInfo>[];
    for (final raw in output.split('\n')) {
      if (raw.trim().isEmpty || raw.startsWith('sl')) continue;
      final m = _tcpLine.firstMatch(raw);
      if (m == null) continue;
      result.add(NetworkConnectionInfo(
        uid: int.tryParse(m.group(6) ?? '0') ?? 0,
        protocol: protocol,
        localAddress: m.group(1),
        localPort: int.tryParse(m.group(2) ?? '', radix: 16),
        remoteAddress: m.group(3),
        remotePort: int.tryParse(m.group(4) ?? '', radix: 16),
        state: m.group(5),
        inode: int.tryParse(m.group(7) ?? ''),
      ));
    }
    return result;
  }
}
