import 'package:injectable/injectable.dart';
import 'package:running_services_monitor/services/shizuku_service.dart';

@lazySingleton
class AppPermissionsService {
  final ShizukuService shizuku;
  AppPermissionsService(this.shizuku);

  Future<List<AppPermission>> list(String packageName) async {
    final out = await shizuku.executeCommandTimeout('dumpsys package $packageName', logCommand: false) ?? '';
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

  Future<String> executeCommandTimeout(String cmd, {bool logCommand = true}) {
    return shizuku.executeCommand(cmd, logCommand: logCommand).timeout(
      const Duration(seconds: 6),
      onTimeout: () => '',
    );
  }
}
