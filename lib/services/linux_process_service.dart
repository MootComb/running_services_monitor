import 'package:injectable/injectable.dart';
import 'package:running_services_monitor/models/linux_process_info.dart';
import 'package:running_services_monitor/parsers/linux_process_parser.dart';
import 'package:running_services_monitor/services/shizuku_service.dart';

@lazySingleton
class LinuxProcessService {
  final ShizukuService _shizuku;
  LinuxProcessService(this._shizuku);

  Future<List<LinuxProcessInfo>> listProcesses() async {
    final out = await _shizuku.executeCommand('ps -A -o USER,PID,PPID,S,NAME 2>/dev/null', logCommand: false) ?? '';
    var processes = LinuxProcessParser.parsePsOutput(out);
    if (processes.isEmpty) {
      final fallback = await _shizuku.executeCommand('ls /proc | grep -E "^[0-9]+$"', logCommand: false) ?? '';
      processes = await _buildFromProc(fallback);
    }
    return processes;
  }

  Future<List<LinuxProcessInfo>> _buildFromProc(String pidsList) async {
    final result = <LinuxProcessInfo>[];
    for (final line in pidsList.split('\n')) {
      final pid = int.tryParse(line.trim());
      if (pid == null) continue;
      final commOut = await _shizuku.executeCommand('cat /proc/\$pid/comm 2>/dev/null', logCommand: false) ?? '';
      final statusOut = await _shizuku.executeCommand('cat /proc/\$pid/status 2>/dev/null | grep -E "^(PPid|Uid):"', logCommand: false) ?? '';
      if (commOut.trim().isEmpty) continue;
      final ppidMatch = RegExp(r'PPid:\s*(\d+)').firstMatch(statusOut);
      final uidMatch = RegExp(r'Uid:\s*(\d+)').firstMatch(statusOut);
      final ppid = int.tryParse(ppidMatch?.group(1) ?? '') ?? 0;
      final uid = int.tryParse(uidMatch?.group(1) ?? '') ?? 0;
      result.add(LinuxProcessInfo(
        pid: pid,
        ppid: ppid,
        uid: uid,
        user: uid.toString(),
        name: commOut.trim(),
      ));
    }
    return result;
  }

  Future<Map<int, List<LinuxProcessInfo>>> buildTree() async {
    final procs = await listProcesses();
    return LinuxProcessParser.buildTree(procs);
  }
}
