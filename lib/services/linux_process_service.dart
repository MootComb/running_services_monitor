import 'package:injectable/injectable.dart';
import 'package:running_services_monitor/core/utils/log_helper.dart';
import 'package:running_services_monitor/models/linux_process_info.dart';
import 'package:running_services_monitor/models/process_metrics.dart';
import 'package:running_services_monitor/parsers/linux_process_parser.dart';
import 'package:running_services_monitor/parsers/metrics_parser.dart';
import 'package:running_services_monitor/services/shizuku_service.dart';

@lazySingleton
class LinuxProcessService {
  final ShizukuService shizuku;
  LinuxProcessService(this.shizuku);

  Future<List<LinuxProcessInfo>> listProcesses() async {
    var out = await shizuku.executeCommand('ps -A -o USER,PID,PPID,S,NAME 2>/dev/null', logCommand: false) ?? '';
    if (out.contains('bad pid')) {
      out = await shizuku.executeCommand('ps -o USER,PID,PPID,S,NAME 2>/dev/null', logCommand: false) ?? '';
    }
    final processes = LinuxProcessParser.parsePsOutput(out);
    logInfo('linux_proc: psLen=${out.length} parsed=${processes.length}');
    return enrich(processes);
  }

  Future<List<LinuxProcessInfo>> enrich(List<LinuxProcessInfo> processes) async {
    final toEnrich = processes.where((p) => !p.name.startsWith('[')).toList();
    if (toEnrich.isEmpty) return processes;

    final script = StringBuffer();
    for (final p in toEnrich) {
      script.writeln('echo "===${p.pid}==="');
      script.writeln('cat /proc/${p.pid}/cmdline 2>/dev/null; echo');
      script.writeln('readlink /proc/${p.pid}/exe 2>/dev/null; echo');
      script.writeln('cat /proc/${p.pid}/oom_score_adj 2>/dev/null; echo');
      script.writeln('cat /proc/${p.pid}/stat 2>/dev/null; echo');
    }

    final out = await shizuku.executeCommand(script.toString(), logCommand: false) ?? '';

    final enriched = <int, Map<String, String>>{};
    int? current;
    for (final line in out.split('\n')) {
      final m = RegExp(r'^===(\d+)===$').firstMatch(line);
      if (m != null) {
        current = int.tryParse(m.group(1)!);
        if (current != null) enriched[current] = {};
        continue;
      }
      if (current == null) continue;
      final bucket = enriched[current]!;
      if (!bucket.containsKey('cmdline')) {
        bucket['cmdline'] = line;
      } else if (!bucket.containsKey('exe')) {
        bucket['exe'] = line;
      } else if (!bucket.containsKey('oom')) {
        bucket['oom'] = line;
      } else if (!bucket.containsKey('stat')) {
        bucket['stat'] = line;
      }
    }

    return processes.map((p) {
      final b = enriched[p.pid];
      if (b == null) return p;
      final cmd = (b['cmdline'] ?? '').replaceAll('\x00', ' ').trim();
      final exe = (b['exe'] ?? '').trim();
      final oom = (b['oom'] ?? '').trim();
      return p.copyWith(
        cmdline: cmd.isEmpty ? null : cmd,
        exePath: exe.isEmpty ? null : exe,
        oomScoreAdj: int.tryParse(oom),
        startTimeTicks: extractStartTicks(b['stat'] ?? ''),
      );
    }).toList();
  }

  int? extractStartTicks(String stat) {
    final idx = stat.lastIndexOf(')');
    if (idx == -1) return null;
    final parts = stat.substring(idx + 2).split(' ');
    if (parts.length < 20) return null;
    return int.tryParse(parts[19]);
  }

  Future<List<int>> lmkdThresholds() async {
    final out = await shizuku.executeCommand('cat /sys/module/lowmemorykiller/parameters/minfree 2>/dev/null', logCommand: false) ?? '';
    return out
        .split(',')
        .map((s) => int.tryParse(s.trim()) ?? 0)
        .where((v) => v > 0)
        .toList();
  }

  Future<Map<int, List<LinuxProcessInfo>>> buildTree() async {
    final procs = await listProcesses();
    return LinuxProcessParser.buildTree(procs);
  }

  Future<ProcessMetrics?> metrics(int pid) async {
    final stat = await shizuku.executeCommand('cat /proc/$pid/stat 2>/dev/null', logCommand: false) ?? '';
    final io = await shizuku.executeCommand('cat /proc/$pid/io 2>/dev/null', logCommand: false) ?? '';
    if (stat.isEmpty) return null;
    final cpu = MetricsParser.parseProcStat(pid, stat);
    final ioM = MetricsParser.parseProcIo(pid, io);
    return cpu.copyWith(ioReadBytes: ioM.ioReadBytes, ioWriteBytes: ioM.ioWriteBytes);
  }
}
