import 'package:running_services_monitor/models/linux_process_info.dart';

class LinuxProcessParser {
  static final _psLineRegex = RegExp(r'^\s*(\S+)\s+(\d+)\s+(\d+)\s+(\S+)\s+(\S+)(?:\s+(.*))?$');
  static final _fallbackRegex = RegExp(r'^(\S+)\s+(\d+)\s+(\d+)\s+(\S+)\s+(\S+)$');

  static List<LinuxProcessInfo> parsePsOutput(String output) {
    final result = <LinuxProcessInfo>[];
    for (final line in output.split('\n')) {
      if (line.trim().isEmpty || line.startsWith('USER')) continue;
      final m = _psLineRegex.firstMatch(line);
      if (m == null) continue;
      final user = m.group(1) ?? '';
      final pid = int.tryParse(m.group(2) ?? '') ?? 0;
      final ppid = int.tryParse(m.group(3) ?? '') ?? 0;
      final state = m.group(4);
      final uid = _parseUid(user);
      final name = m.group(5) ?? '';
      final cmdline = m.group(6)?.trim();
      if (pid <= 0) continue;
      result.add(LinuxProcessInfo(
        pid: pid,
        ppid: ppid,
        uid: uid,
        user: user,
        name: name,
        cmdline: cmdline,
        state: state,
      ));
    }
    return result;
  }

  static List<LinuxProcessInfo> parseFallback(String output) {
    final result = <LinuxProcessInfo>[];
    for (final line in output.split('\n')) {
      final t = line.trim();
      if (t.isEmpty) continue;
      final m = _fallbackRegex.firstMatch(t);
      if (m == null) continue;
      final user = m.group(1) ?? '';
      final pid = int.tryParse(m.group(2) ?? '') ?? 0;
      final ppid = int.tryParse(m.group(3) ?? '') ?? 0;
      final name = m.group(4) ?? '';
      if (pid <= 0) continue;
      result.add(LinuxProcessInfo(
        pid: pid,
        ppid: ppid,
        uid: _parseUid(user),
        user: user,
        name: name,
      ));
    }
    return result;
  }

  static int _parseUid(String user) {
    final n = int.tryParse(user);
    if (n != null) return n;
    return 0;
  }

  static Map<int, List<LinuxProcessInfo>> buildTree(List<LinuxProcessInfo> processes) {
    final map = <int, List<LinuxProcessInfo>>{};
    for (final p in processes) {
      map.putIfAbsent(p.ppid, () => []).add(p);
    }
    return map;
  }
}
