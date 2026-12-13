import 'package:injectable/injectable.dart';
import 'package:running_services_monitor/services/shizuku_service.dart';

@lazySingleton
class AppPermissionsService {
  final ShizukuService shizuku;
  AppPermissionsService(this.shizuku);

  Future<List<AppPermission>> list(String packageName) async {
    String out = '';
    try {
      out = await shizuku
          .executeCommand('dumpsys package $packageName', logCommand: false)
          .timeout(const Duration(seconds: 6), onTimeout: () => '') ?? '';
    } catch (_) {
      out = '';
    }
    final result = <AppPermission>[];
    final requested = RegExp(r'^\s*(android\.permission\.[A-Z0-9_]+):\s*granted=(true|false)').allMatches(out);
    final seen = <String>{};
    for (final m in requested) {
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
