import 'package:running_services_monitor/models/wakelock_info.dart';

class WakelockParser {
  static final _acqLine = RegExp(
    r"^\s*(PARTIAL_WAKE_LOCK|SCREEN_DIM_WAKE_LOCK|SCREEN_BRIGHT_WAKE_LOCK|FULL_WAKE_LOCK|PROXIMITY_SCREEN_OFF_WAKE_LOCK|DOZE_WAKE_LOCK|DRAW_WAKE_LOCK)\s+'([^']+)'(.*)$",
  );
  static final _uidRegex = RegExp(r'uid=(\d+)');
  static final _pidRegex = RegExp(r'pid=(\d+)');
  static final _durRegex = RegExp(r'ACQ=-?(\d+)(ms|m|s|h)?(\d+)?(ms|s)?');

  static List<WakelockInfo> parseDumpsysPower(String output) {
    final result = <WakelockInfo>[];
    var inSection = false;
    for (final raw in output.split('\n')) {
      final line = raw.trimRight();
      if (line.startsWith('Wake Locks:')) {
        inSection = true;
        continue;
      }
      if (inSection && (line.isEmpty || line.startsWith('Suspend Blockers'))) {
        inSection = false;
        continue;
      }
      if (!inSection) continue;
      final m = _acqLine.firstMatch(line);
      if (m == null) continue;
      final type = m.group(1);
      final name = m.group(2) ?? '';
      final rest = m.group(3) ?? '';
      final uid = _uidRegex.firstMatch(rest)?.group(1);
      final pid = _pidRegex.firstMatch(rest)?.group(1);
      result.add(WakelockInfo(
        name: name,
        type: type,
        ownerUid: uid,
        ownerPid: pid,
        isHeld: true,
        heldMs: _parseAcqMs(rest),
      ));
    }
    return result;
  }

  static int? _parseAcqMs(String rest) {
    final idx = rest.indexOf('ACQ=');
    if (idx == -1) return null;
    final token = rest.substring(idx + 4).split(' ').first;
    final t = token.replaceAll('-', '');
    final mm = RegExp(r'(?:(\d+)h)?(?:(\d+)m)?(?:(\d+)s)?(?:(\d+)ms)?').firstMatch(t);
    if (mm == null) return null;
    final h = int.tryParse(mm.group(1) ?? '') ?? 0;
    final mi = int.tryParse(mm.group(2) ?? '') ?? 0;
    final s = int.tryParse(mm.group(3) ?? '') ?? 0;
    final ms = int.tryParse(mm.group(4) ?? '') ?? 0;
    final total = h * 3600000 + mi * 60000 + s * 1000 + ms;
    return total == 0 ? null : total;
  }
}
