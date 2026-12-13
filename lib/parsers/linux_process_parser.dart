import 'package:running_services_monitor/models/linux_process_info.dart';

class LinuxProcessParser {
  static final _psLine = RegExp(r'^\s*(\S+)\s+(\d+)\s+(\d+)\s+(\S+)\s+(\S+)(?:\s+(.*))?$');

  static List<LinuxProcessInfo> parsePsOutput(String output) {
    final result = <LinuxProcessInfo>[];
    for (final raw in output.split('\n')) {
      final line = raw.trimRight();
      if (line.trim().isEmpty) continue;
      if (line.startsWith('USER')) continue;
      if (line.contains('bad pid')) continue;
      final m = _psLine.firstMatch(line);
      if (m == null) continue;
      final user = m.group(1) ?? '';
      final pid = int.tryParse(m.group(2) ?? '') ?? 0;
      final ppid = int.tryParse(m.group(3) ?? '') ?? 0;
      final state = m.group(4);
      final name = m.group(5) ?? '';
      if (pid <= 0) continue;
      result.add(LinuxProcessInfo(
        pid: pid,
        ppid: ppid,
        uid: int.tryParse(user) ?? 0,
        user: user,
        name: name,
        state: state,
      ));
    }
    return result;
  }

  static Map<int, List<LinuxProcessInfo>> buildTree(List<LinuxProcessInfo> processes) {
    final map = <int, List<LinuxProcessInfo>>{};
    for (final p in processes) {
      map.putIfAbsent(p.ppid, () => []).add(p);
    }
    return map;
  }
}
