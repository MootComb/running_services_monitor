import 'package:running_services_monitor/models/wakelock_info.dart';

class WakelockParser {
  static final _lineRegex = RegExp(r'^\s*([A-Za-z0-9_./:-]+)\s*:\s*(.*)$');
  static final _heldRegex = RegExp(r'held\s*=\s*(\w+)', caseSensitive: false);
  static final _timeRegex = RegExp(r'(\d+)\s*ms');

  static List<WakelockInfo> parseDumpsysPower(String output) {
    final result = <WakelockInfo>[];
    var inSection = false;
    for (final raw in output.split('\n')) {
      final line = raw.trimRight();
      if (line.contains('Wake Locks: size=') || line.contains('Wake Locks')) {
        inSection = true;
        continue;
      }
      if (inSection && line.trim().isEmpty) {
        inSection = false;
        continue;
      }
      if (!inSection) continue;
      final m = _lineRegex.firstMatch(line);
      if (m == null) continue;
      final name = m.group(1)?.trim() ?? '';
      if (name.isEmpty || name.toLowerCase().contains('wake')) continue;
      final rest = m.group(2) ?? '';
      final held = _heldRegex.firstMatch(rest)?.group(1)?.toLowerCase() == 'true';
      final ms = int.tryParse(_timeRegex.firstMatch(rest)?.group(1) ?? '');
      result.add(WakelockInfo(name: name, isHeld: held, heldMs: ms));
    }
    return result;
  }
}
