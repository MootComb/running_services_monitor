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
      final fallback = await _shizuku.executeCommand('for p in /proc/[0-9]*; do echo "$(stat -c %U $p) $(basename $p) $(awk \'/^PPid/{print $2}\' $p/status 2>/dev/null) $(awk \'/^Name/{print $2}\' $p/comm 2>/dev/null)"; done', logCommand: false) ?? '';
      processes = LinuxProcessParser.parseFallback(fallback);
    }
    return processes;
  }

  Future<Map<int, List<LinuxProcessInfo>>> buildTree() async {
    final procs = await listProcesses();
    return LinuxProcessParser.buildTree(procs);
  }
}
