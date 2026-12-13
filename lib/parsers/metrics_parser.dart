import 'package:running_services_monitor/models/process_metrics.dart';

class MetricsParser {
  static ProcessMetrics parseProcStat(int pid, String stat) {
    final parts = stat.split(' ');
    if (parts.length < 15) return ProcessMetrics(pid: pid);
    final utime = int.tryParse(parts[13]) ?? 0;
    final stime = int.tryParse(parts[14]) ?? 0;
    return ProcessMetrics(pid: pid, cpuPercent: (utime + stime).toDouble());
  }

  static ProcessMetrics parseProcIo(int pid, String io) {
    var read = 0.0;
    var write = 0.0;
    for (final line in io.split('\n')) {
      if (line.startsWith('rchar:')) read = double.tryParse(line.substring(6).trim()) ?? 0;
      if (line.startsWith('wchar:')) write = double.tryParse(line.substring(6).trim()) ?? 0;
    }
    return ProcessMetrics(pid: pid, ioReadBytes: read, ioWriteBytes: write);
  }
}
