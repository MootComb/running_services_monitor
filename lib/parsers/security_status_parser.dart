import 'package:running_services_monitor/models/security_status.dart';

class SecurityStatusParser {
  static final _selinuxRegex = RegExp(r'Current mode:\s*(\w+)', multiLine: true);
  static final _patchRegex = RegExp(r'ro\.build\.version\.security_patch=([\w-]+)', multiLine: true);
  static final _fingerprintRegex = RegExp(r'ro\.build\.fingerprint=([\w./:_-]+)', multiLine: true);
  static final _sdkRegex = RegExp(r'ro\.build\.version\.sdk=(\d+)', multiLine: true);

  static SecurityStatus parse(String getpropOutput, {String? selinuxOutput, bool? rootAvailable, bool? adbEnabled}) {
    return SecurityStatus(
      selinuxMode: selinuxOutput != null ? _selinuxRegex.firstMatch(selinuxOutput)?.group(1) : null,
      securityPatch: _patchRegex.firstMatch(getpropOutput)?.group(1),
      buildFingerprint: _fingerprintRegex.firstMatch(getpropOutput)?.group(1),
      sdkVersion: int.tryParse(_sdkRegex.firstMatch(getpropOutput)?.group(1) ?? ''),
      rootAvailable: rootAvailable,
      adbEnabled: adbEnabled,
    );
  }
}
