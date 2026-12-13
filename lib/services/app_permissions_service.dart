import 'package:injectable/injectable.dart';
import 'package:running_services_monitor/services/shizuku_service.dart';

@lazySingleton
class AppPermissionsService {
  final ShizukuService shizuku;
  AppPermissionsService(this.shizuku);

  static const dangerous = {
    'android.permission.CAMERA',
    'android.permission.RECORD_AUDIO',
    'android.permission.READ_CONTACTS',
    'android.permission.WRITE_CONTACTS',
    'android.permission.READ_CALENDAR',
    'android.permission.WRITE_CALENDAR',
    'android.permission.READ_CALL_LOG',
    'android.permission.WRITE_CALL_LOG',
    'android.permission.READ_PHONE_STATE',
    'android.permission.READ_PHONE_NUMBERS',
    'android.permission.CALL_PHONE',
    'android.permission.ANSWER_PHONE_CALLS',
    'android.permission.READ_SMS',
    'android.permission.SEND_SMS',
    'android.permission.RECEIVE_SMS',
    'android.permission.RECEIVE_MMS',
    'android.permission.RECEIVE_WAP_PUSH',
    'android.permission.ACCESS_FINE_LOCATION',
    'android.permission.ACCESS_COARSE_LOCATION',
    'android.permission.ACCESS_BACKGROUND_LOCATION',
    'android.permission.BODY_SENSORS',
    'android.permission.BODY_SENSORS_BACKGROUND',
    'android.permission.ACTIVITY_RECOGNITION',
    'android.permission.POST_NOTIFICATIONS',
    'android.permission.BLUETOOTH_CONNECT',
    'android.permission.BLUETOOTH_SCAN',
    'android.permission.BLUETOOTH_ADVERTISE',
    'android.permission.NEARBY_WIFI_DEVICES',
    'android.permission.UWB_RANGING',
    'android.permission.READ_MEDIA_IMAGES',
    'android.permission.READ_MEDIA_VIDEO',
    'android.permission.READ_MEDIA_AUDIO',
    'android.permission.READ_MEDIA_VISUAL_USER_SELECTED',
    'android.permission.ACCESS_MEDIA_LOCATION',
    'android.permission.READ_EXTERNAL_STORAGE',
    'android.permission.WRITE_EXTERNAL_STORAGE',
    'android.permission.SYSTEM_ALERT_WINDOW',
    'android.permission.MANAGE_EXTERNAL_STORAGE',
    'android.permission.REQUEST_INSTALL_PACKAGES',
    'android.permission.SCHEDULE_EXACT_ALARM',
    'android.permission.USE_EXACT_ALARM',
    'android.permission.PACKAGE_USAGE_STATS',
    'android.permission.WRITE_SETTINGS',
    'android.permission.ACCESS_NOTIFICATION_POLICY',
  };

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
      if (!dangerous.contains(name)) continue;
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
