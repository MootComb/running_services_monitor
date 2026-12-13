import 'package:injectable/injectable.dart';
import 'package:running_services_monitor/models/security_status.dart';
import 'package:running_services_monitor/parsers/security_status_parser.dart';
import 'package:running_services_monitor/services/shizuku_service.dart';

@lazySingleton
class SecurityStatusService {
  final ShizukuService _shizuku;
  SecurityStatusService(this._shizuku);

  Future<SecurityStatus> fetchStatus() async {
    var getprop = await _shizuku.executeCommand('getprop', logCommand: false) ?? '';
    if (getprop.isEmpty) {
      getprop = await _shizuku.executeCommand('getprop | cat', logCommand: false) ?? '';
    }
    final selinux = await _shizuku.executeCommand('getenforce 2>/dev/null || echo Unknown', logCommand: false) ?? '';
    final adb = await _shizuku.executeCommand('settings get global adb_enabled 2>/dev/null', logCommand: false) ?? '';
    return SecurityStatusParser.parse(
      getprop,
      selinuxOutput: selinux,
      adbEnabled: adb.trim() == '1',
    );
  }
}
