import 'package:injectable/injectable.dart';
import 'package:running_services_monitor/core/utils/log_helper.dart';
import 'package:running_services_monitor/models/linux_process_info.dart';
import 'package:running_services_monitor/parsers/linux_process_parser.dart';
import 'package:running_services_monitor/services/shizuku_service.dart';

@lazySingleton
class LinuxProcessService {
  final ShizukuService _shizuku;
  LinuxProcessService(this._shizuku);

  Future<List<LinuxProcessInfo>> listProcesses() async {
    final out = await _shizuku.executeCommand('ps -A -o USER,PID,PPID,S,NAME 2>/dev/null', logCommand: false) ?? '';
    final processes = LinuxProcessParser.parsePsOutput(out);
    logInfo('linux_proc: psLen=${out.length} parsed=${processes.length}');
    if (processes.isNotEmpty) return processes;
    final fb = await _buildFromProc();
    logInfo('linux_proc: fallback=${fb.length}');
    return fb;
  }

  Future<List<LinuxProcessInfo>> _buildFromProc() async {
    final pidsRaw = await _shizuku.executeCommand('ls /proc', logCommand: false) ?? '';
    final pids = <int>[];
    for (final line in pidsRaw.split('\n')) {
      final pid = int.tryParse(line.trim());
      if (pid != null) pids.add(pid);
    }
    final result = <LinuxProcessInfo>[];
    for (final pid in pids) {
      final comm = await _shizuku.executeCommand('cat /proc/$pid/comm 2>/dev/null', logCommand: false) ?? '';
      final name = comm.trim();
      if (name.isEmpty) continue;
      final status = await _shizuku.executeCommand('cat /proc/$pid/status 2>/dev/null', logCommand: false) ?? '';
      var ppid = 0;
      var uid = 0;
      for (final line in status.split('\n')) {
        if (line.startsWith('PPid:')) {
          ppid = int.tryParse(line.substring(5).trim()) ?? 0;
        } else if (line.startsWith('Uid:')) {
          final parts = line.substring(4).trim().split(RegExp(r'\s+'));
          if (parts.isNotEmpty) uid = int.tryParse(parts.first) ?? 0;
        }
      }
      result.add(LinuxProcessInfo(pid: pid, ppid: ppid, uid: uid, user: uid.toString(), name: name));
    }
    return result;
  }

  Future<Map<int, List<LinuxProcessInfo>>> buildTree() async {
    final procs = await listProcesses();
    return LinuxProcessParser.buildTree(procs);
  }
}
