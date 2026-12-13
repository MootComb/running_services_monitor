import 'package:injectable/injectable.dart';
import 'package:running_services_monitor/services/shizuku_service.dart';

@lazySingleton
class AppOpsService {
  final ShizukuService shizuku;
  AppOpsService(this.shizuku);

  static const knownOps = [
    'SYSTEM_ALERT_WINDOW',
    'RUN_IN_BACKGROUND',
    'BOOT_COMPLETED',
    'MANAGE_EXTERNAL_STORAGE',
    'REQUEST_INSTALL_PACKAGES',
    'QUERY_ALL_PACKAGES',
    'SCHEDULE_EXACT_ALARM',
    'USE_EXACT_ALARM',
    'PACKAGE_USAGE_STATS',
    'ACCESS_NOTIFICATION_POLICY',
    'WRITE_SETTINGS',
    'PICTURE_IN_PICTURE',
    'FOREGROUND_SERVICE',
    'POST_NOTIFICATION',
  ];

  Future<Map<String, String>> list(String packageName) async {
    final result = <String, String>{};
    for (final op in knownOps) {
      String out = '';
      try {
        out = await shizuku
            .executeCommand('appops get $packageName $op', logCommand: false)
            .timeout(const Duration(seconds: 4), onTimeout: () => '') ?? '';
      } catch (_) {
        out = '';
      }
      final mode = RegExp(r'mode=(\w+)').firstMatch(out)?.group(1);
      result[op] = mode ?? 'default';
    }
    return result;
  }
}
