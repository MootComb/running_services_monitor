import 'package:injectable/injectable.dart';
import 'package:running_services_monitor/services/shizuku_service.dart';

@lazySingleton
class AppOpsService {
  final ShizukuService shizuku;
  AppOpsService(this.shizuku);

  Future<Map<String, String>> list(String packageName) async {
    String out = '';
    for (final cmd in ['appops get $packageName', 'su -c "appops get $packageName"']) {
      try {
        final res = await shizuku
            .executeCommand(cmd, logCommand: false)
            .timeout(const Duration(seconds: 8), onTimeout: () => null);
        if (res != null && res.trim().isNotEmpty) {
          out = res;
          break;
        }
      } catch (_) {}
    }
    if (out.isEmpty) return const {};
    return _parse(out);
  }

  Map<String, String> _parse(String out) {
    final result = <String, String>{};
    final re = RegExp(r'^([A-Z][A-Z0-9_]+):\s*(allow|ignore|deny|default|foreground|ask|errored)$');
    for (final line in out.split('\n')) {
      final m = re.firstMatch(line.trim());
      if (m == null) continue;
      result[m.group(1)!] = m.group(2)!;
    }
    return result;
  }
}
