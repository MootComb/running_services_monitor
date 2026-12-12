import 'package:running_services_monitor/models/wakelock_info.dart';

class WakelockParser {
  static final _lineRegex = RegExp(r'^\s*(Wake\s+Lock|WakeLock)\s+(.+?)\s*:\s*(.*)$');
  static final _heldRegex = RegExp(r'held\s*=\s*(\w+)');
  static final _timeRegex = RegExp(r'(\d+)\s*ms');

  static List<WakelockInfo> parseDumpsysPower(String output) {
    final result = <WakelockInfo>[];
    var inWakelocks = false;
    for (final raw in output.split('\n')) {
      final line = raw.trimRight();
      if (line.contains('Wake Locks: size=')) {
        inWakelocks = true;
        continue;
      }
      if (inWakelocks && line.trim().isEmpty) {
        inWakelocks = false;
        continue;
      }
      if (!inWakelocks) continue;
      final m = _lineRegex.firstMatch(line);
      if (m == null) continue;
      final name = m.group(2)?.trim() ?? '';
      final rest = m.group(3) ?? '';
      final held = _heldRegex.firstMatch(rest)?.group(1)?.toLowerCase() == 'true';
      final ms = int.tryParse(_timeRegex.firstMatch(rest)?.group(1) ?? '');
      result.add(WakelockInfo(name: name, isHeld: held, heldMs: ms));
    }
    return result;
  }
}
