import 'package:injectable/injectable.dart';
import 'package:running_services_monitor/services/shizuku_service.dart';

@lazySingleton
class AppControlService {
  final ShizukuService _shizuku;

  AppControlService(this._shizuku);

  Future<bool> disable(String packageName) => _run('pm disable-user --user 0 $packageName');
  Future<bool> enable(String packageName) => _run('pm enable $packageName');
  Future<bool> freeze(String packageName) => _run('am set-standby-bucket $packageName restricted');
  Future<bool> unfreeze(String packageName) => _run('am set-standby-bucket $packageName active');
  Future<bool> uninstallForUser(String packageName) => _run('pm uninstall --user 0 $packageName');
  Future<bool> uninstallKeepData(String packageName) => _run('pm uninstall -k --user 0 $packageName');
  Future<bool> grantPermission(String packageName, String permission) => _run('pm grant $packageName $permission');
  Future<bool> revokePermission(String packageName, String permission) => _run('pm revoke $packageName $permission');
  Future<bool> setAppOp(String packageName, String op, String mode) => _run('appops set $packageName $op $mode');

  Future<bool> _run(String cmd) async {
    try {
      final out = await _shizuku.executeCommand(cmd);
      return out == null || !out.toLowerCase().contains('error');
    } catch (_) {
      return false;
    }
  }
}
