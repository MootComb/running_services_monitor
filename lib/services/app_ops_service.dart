import 'package:injectable/injectable.dart';
import 'package:running_services_monitor/services/shizuku_service.dart';

@lazySingleton
class AppOpsService {
  final ShizukuService shizuku;
  AppOpsService(this.shizuku);

  static const knownOps = [
    'SYSTEM_ALERT_WINDOW',
    'MANAGE_EXTERNAL_STORAGE',
    'REQUEST_INSTALL_PACKAGES',
    'PACKAGE_USAGE_STATS',
    'SCHEDULE_EXACT_ALARM',
    'USE_EXACT_ALARM',
    'ACCESS_NOTIFICATION_POLICY',
    'WRITE_SETTINGS',
    'PICTURE_IN_PICTURE',
    'RUN_IN_BACKGROUND',
    'RUN_ANY_IN_BACKGROUND',
    'QUERY_ALL_PACKAGES',
  ];

  Future<Map<String, String>> list(String packageName) async {
    final result = <String, String>{};
    for (final op in knownOps) {
      String out = '';
      for (final cmd in ['appops get $packageName $op', 'su -c "appops get $packageName $op"']) {
        try {
          final res = await shizuku
              .executeCommand(cmd, logCommand: false)
              .timeout(const Duration(seconds: 4), onTimeout: () => null);
          if (res != null && res.trim().isNotEmpty && !res.contains('No operations')) {
            out = res;
            break;
          }
        } catch (_) {}
      }
      if (out.isEmpty) continue;
      final m = RegExp(r'^[A-Z][A-Z0-9_]+:\s*(allow|ignore|deny|default|foreground|ask|errored)').firstMatch(out.trim());
      if (m == null) continue;
      var mode = m.group(1)!;
      if (mode == 'foreground') mode = 'allow';
      if (mode == 'ask') mode = 'default';
      result[op] = mode;
    }
    return result;
  }
}
