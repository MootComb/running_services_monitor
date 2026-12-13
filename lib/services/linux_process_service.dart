import 'package:injectable/injectable.dart';
import 'package:running_services_monitor/models/linux_process_info.dart';
import 'package:running_services_monitor/parsers/linux_process_parser.dart';
import 'package:running_services_monitor/services/shizuku_service.dart';

@lazySingleton
class LinuxProcessService {
  final ShizukuService _shizuku;
  LinuxProcessService(this._shizuku);

  static const _psCmd = r'ps -A -o USER,PID,PPID,S,NAME 2>/dev/null';
  static const _procCmd =
      r'for p in /proc/[0-9]*; do echo "=== $(basename $p)"; cat $p/comm 2>/dev/null; grep -E "^(PPid|Uid):" $p/status 2>/dev/null; done';

  Future<List<LinuxProcessInfo>> listProcesses() async {
    final out = await _shizuku.executeCommand(_psCmd, logCommand: false) ?? '';
    final processes = LinuxProcessParser.parsePsOutput(out);
    if (processes.isNotEmpty) return processes;
    return _buildFromProc();
  }

  Future<List<LinuxProcessInfo>> _buildFromProc() async {
    final combined = await _shizuku.executeCommand(_procCmd, logCommand: false) ?? '';
    final result = <LinuxProcessInfo>[];
    var currentPid = 0;
    String? name;
    var ppid = 0;
    var uid = 0;
    void flush() {
      if (currentPid > 0 && name != null) {
        result.add(LinuxProcessInfo(
          pid: currentPid,
          ppid: ppid,
          uid: uid,
          user: uid.toString(),
          name: name!,
        ));
      }
      name = null;
      ppid = 0;
      uid = 0;
    }
    for (final raw in combined.split('\n')) {
      final line = raw.trim();
      if (line.startsWith('=== ')) {
        flush();
        currentPid = int.tryParse(line.substring(4)) ?? 0;
        continue;
      }
      if (currentPid == 0) continue;
      if (line.startsWith('PPid:')) {
        ppid = int.tryParse(line.substring(5).trim()) ?? 0;
      } else if (line.startsWith('Uid:')) {
        uid = int.tryParse(line.substring(4).trim().split(RegExp(r"\s+")).first) ?? 0;
      } else if (line.isNotEmpty && name == null) {
        name = line;
      }
    }
    flush();
    return result;
  }

  Future<Map<int, List<LinuxProcessInfo>>> buildTree() async {
    final procs = await listProcesses();
    return LinuxProcessParser.buildTree(procs);
  }
}
