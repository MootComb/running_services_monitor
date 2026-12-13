import 'package:injectable/injectable.dart';
import 'package:running_services_monitor/services/shizuku_service.dart';

@lazySingleton
class AppPermissionsService {
  final ShizukuService shizuku;
  AppPermissionsService(this.shizuku);

  Future<List<AppPermission>> list(String packageName) async {
    String out = '';
    for (final cmd in ['dumpsys package $packageName', 'su -c "dumpsys package $packageName"']) {
      try {
        final res = await shizuku
            .executeCommand(cmd, logCommand: false)
            .timeout(const Duration(seconds: 8), onTimeout: () => null);
        if (res != null && res.contains('granted=')) {
          out = res;
          break;
        }
      } catch (_) {}
    }
    if (out.isEmpty) return const [];
    final result = <AppPermission>[];
    final re = RegExp(r'^\s*([\w.]+):\s*granted=(true|false)');
    final seen = <String>{};
    for (final line in out.split('\n')) {
      final m = re.firstMatch(line);
      if (m == null) continue;
      final name = m.group(1)!;
      if (seen.add(name)) {
        result.add(AppPermission(name: name, granted: m.group(2) == 'true'));
      }
    }
    return result;
  }
}

class AppPermission {
  final String name;
  final bool granted;

  const AppPermission({required this.name, required this.granted});
}
