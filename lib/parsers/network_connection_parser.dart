import 'package:running_services_monitor/models/network_connection_info.dart';

class NetworkConnectionParser {
  static final _line = RegExp(
    r'^\s*\d+:\s+([0-9A-Fa-f]{8,32}):([0-9A-Fa-f]{4})\s+([0-9A-Fa-f]{8,32}):([0-9A-Fa-f]{4})\s+([0-9A-Fa-f]{2})\s+[0-9A-Fa-f]{8}:[0-9A-Fa-f]{8}\s+[0-9A-Fa-f]{2}:[0-9A-Fa-f]{8}\s+[0-9A-Fa-f]{8}\s+(\d+)\s+(\d+)\s+(\d+)',
  );

  static List<NetworkConnectionInfo> parseProcNetTcp(String output, String protocol) {
    final result = <NetworkConnectionInfo>[];
    for (final raw in output.split('\n')) {
      if (raw.trim().isEmpty || raw.startsWith('  sl') || raw.startsWith(' sl')) continue;
      final m = _line.firstMatch(raw);
      if (m == null) continue;
      final uid = int.tryParse(m.group(6) ?? '0') ?? 0;
      result.add(NetworkConnectionInfo(
        uid: uid,
        protocol: protocol,
        localAddress: _decodeAddr(m.group(1) ?? ''),
        localPort: int.tryParse(m.group(2) ?? '', radix: 16) ?? 0,
        remoteAddress: _decodeAddr(m.group(3) ?? ''),
        remotePort: int.tryParse(m.group(4) ?? '', radix: 16) ?? 0,
        state: m.group(5),
        inode: int.tryParse(m.group(8) ?? '') ?? 0,
      ));
    }
    return result;
  }

  static String _decodeAddr(String hex) {
    if (hex.length <= 8) {
      return hex;
    }
    return hex;
  }
}
