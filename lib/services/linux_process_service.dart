import 'package:injectable/injectable.dart';
import 'package:running_services_monitor/core/utils/log_helper.dart';
import 'package:running_services_monitor/models/linux_process_info.dart';
import 'package:running_services_monitor/models/process_metrics.dart';
import 'package:running_services_monitor/parsers/linux_process_parser.dart';
import 'package:running_services_monitor/parsers/metrics_parser.dart';
import 'package:running_services_monitor/services/shizuku_service.dart';

@lazySingleton
class LinuxProcessService {
  final ShizukuService _shizuku;
  LinuxProcessService(this._shizuku);

  Future<List<LinuxProcessInfo>> listProcesses() async {
    var out = await _shizuku.executeCommand('ps -A -o USER,PID,PPID,S,NAME 2>/dev/null', logCommand: false) ?? '';
    if (out.contains('bad pid')) {
      out = await _shizuku.executeCommand('ps -o USER,PID,PPID,S,NAME 2>/dev/null', logCommand: false) ?? '';
    }
    final processes = LinuxProcessParser.parsePsOutput(out);
    logInfo('linux_proc: psLen=${out.length} parsed=${processes.length}');
    return _enrich(processes);
  }

  Future<List<LinuxProcessInfo>> _enrich(List<LinuxProcessInfo> processes) async {
    final result = <LinuxProcessInfo>[];
    for (final p in processes) {
      if (p.name.startsWith('[')) {
        result.add(p);
        continue;
      }
      final cmd = await _shizuku.executeCommand('cat /proc/${p.pid}/cmdline 2>/dev/null', logCommand: false) ?? '';
      final exe = await _shizuku.executeCommand('readlink /proc/${p.pid}/exe 2>/dev/null', logCommand: false) ?? '';
      final oom = await _shizuku.executeCommand('cat /proc/${p.pid}/oom_score_adj 2>/dev/null', logCommand: false) ?? '';
      final stat = await _shizuku.executeCommand('cat /proc/${p.pid}/stat 2>/dev/null', logCommand: false) ?? '';
      result.add(p.copyWith(
        cmdline: cmd.replaceAll('\x00', ' ').trim().isEmpty ? null : cmd.replaceAll('\x00', ' ').trim(),
        exePath: exe.trim().isEmpty ? null : exe.trim(),
        oomScoreAdj: int.tryParse(oom.trim()),
        startTimeTicks: _extractStartTicks(stat),
      ));
    }
    return result;
  }

  int? _extractStartTicks(String stat) {
    final idx = stat.lastIndexOf(')');
    if (idx == -1) return null;
    final parts = stat.substring(idx + 2).split(' ');
    if (parts.length < 20) return null;
    return int.tryParse(parts[19]);
  }

  Future<Map<int, List<LinuxProcessInfo>>> buildTree() async {
    final procs = await listProcesses();
    return LinuxProcessParser.buildTree(procs);
  }

  Future<ProcessMetrics?> metrics(int pid) async {
    final stat = await _shizuku.executeCommand('cat /proc/$pid/stat 2>/dev/null', logCommand: false) ?? '';
    final io = await _shizuku.executeCommand('cat /proc/$pid/io 2>/dev/null', logCommand: false) ?? '';
    if (stat.isEmpty) return null;
    final cpu = MetricsParser.parseProcStat(pid, stat);
    final ioM = MetricsParser.parseProcIo(pid, io);
    return cpu.copyWith(ioReadBytes: ioM.ioReadBytes, ioWriteBytes: ioM.ioWriteBytes);
  }
}
