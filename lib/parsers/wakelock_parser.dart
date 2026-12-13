import 'package:running_services_monitor/models/wakelock_info.dart';

class WakelockParser {
  static final _heldLine = RegExp(r'^\s*(?:Wake\s+Lock|WakeLock)\s+(.+?)\s*:\s*(.*)$');
  static final _altLine = RegExp(r'^\s*([A-Za-z0-9_./:-]+)\s*:\s*held=(true|false).*?(\d+)\s*ms');
  static final _heldRegex = RegExp(r'held\s*=\s*(\w+)', caseSensitive: false);
  static final _timeRegex = RegExp(r'(\d+)\s*ms');

  static List<WakelockInfo> parseDumpsysPower(String output) {
    final result = <WakelockInfo>[];
    var inSection = false;
    for (final raw in output.split('\n')) {
      final line = raw.trimRight();
      if (line.contains('Wake Locks')) {
        inSection = true;
        continue;
      }
      if (inSection && line.trim().isEmpty) {
        inSection = false;
        continue;
      }
      if (!inSection) continue;
      final alt = _altLine.firstMatch(line);
      if (alt != null) {
        result.add(WakelockInfo(
          name: alt.group(1) ?? '',
          isHeld: alt.group(2) == 'true',
          heldMs: int.tryParse(alt.group(3) ?? ''),
        ));
        continue;
      }
      final m = _heldLine.firstMatch(line);
      if (m == null) continue;
      final name = m.group(1)?.trim() ?? '';
      if (name.isEmpty) continue;
      final rest = m.group(2) ?? '';
      result.add(WakelockInfo(
        name: name,
        isHeld: _heldRegex.firstMatch(rest)?.group(1)?.toLowerCase() == 'true',
        heldMs: int.tryParse(_timeRegex.firstMatch(rest)?.group(1) ?? ''),
      ));
    }
    return result;
  }
}
