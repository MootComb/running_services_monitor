import 'package:injectable/injectable.dart';
import 'package:running_services_monitor/models/linux_process_info.dart';
import 'package:running_services_monitor/parsers/linux_process_parser.dart';
import 'package:running_services_monitor/services/shizuku_service.dart';

@lazySingleton
class LinuxProcessService {
  final ShizukuService _shizuku;
  LinuxProcessService(this._shizuku);

  Future<List<LinuxProcessInfo>> listProcesses() async {
    final out = await _shizuku.executeCommand('ps -A -o USER,PID,PPID,S,NAME,ARGS', logCommand: false) ?? '';
    final processes = LinuxProcessParser.parsePsOutput(out);
    final exeMap = await _exeMap();
    return processes.map((p) => p.copyWith(exePath: exeMap[p.pid])).toList();
  }

  Future<Map<int, String>> _exeMap() async {
    final out = await _shizuku.executeCommand('ls -l /proc/[0-9]*/exe 2>/dev/null', logCommand: false) ?? '';
    final map = <int, String>{};
    final re = RegExp(r'/proc/(\d+)/exe -> (\S+)');
    for (final m in re.allMatches(out)) {
      final pid = int.tryParse(m.group(1) ?? '');
      if (pid != null) map[pid] = m.group(2) ?? '';
    }
    return map;
  }

  Future<Map<int, List<LinuxProcessInfo>>> buildTree() async {
    final procs = await listProcesses();
    return LinuxProcessParser.buildTree(procs);
  }
}
