import 'package:injectable/injectable.dart';
import 'package:running_services_monitor/core/utils/log_helper.dart';
import 'package:running_services_monitor/models/security_status.dart';
import 'package:running_services_monitor/parsers/security_status_parser.dart';
import 'package:running_services_monitor/services/shizuku_service.dart';

@lazySingleton
class SecurityStatusService {
  final ShizukuService _shizuku;
  SecurityStatusService(this._shizuku);

  Future<SecurityStatus> fetchStatus() async {
    final patch = await _shizuku.executeCommand('/system/bin/getprop ro.build.version.security_patch', logCommand: false) ?? '';
    final fingerprint = await _shizuku.executeCommand('/system/bin/getprop ro.build.fingerprint', logCommand: false) ?? '';
    final sdk = await _shizuku.executeCommand('/system/bin/getprop ro.build.version.sdk', logCommand: false) ?? '';
    final selinux = await _shizuku.executeCommand('/system/bin/getenforce', logCommand: false) ?? '';
    final adb = await _shizuku.executeCommand('/system/bin/settings get global adb_enabled 2>/dev/null', logCommand: false) ?? '';
    final verified = await _shizuku.executeCommand('/system/bin/getprop ro.boot.verifiedbootstate', logCommand: false) ?? '';
    logInfo('security: patch=$patch sdk=$sdk selinux=$selinux adb=$adb verified=$verified');
    return SecurityStatusParser.parse(
      selinuxMode: selinux,
      verifiedBoot: verified,
      securityPatch: patch,
      buildFingerprint: fingerprint,
      sdkVersion: int.tryParse(sdk.trim()),
      adbEnabled: adb.trim() == '1',
    );
  }
}
