import 'package:running_services_monitor/models/security_status.dart';

class SecurityStatusParser {
  static SecurityStatus parse({
    String? selinuxMode,
    String? verifiedBoot,
    String? securityPatch,
    String? buildFingerprint,
    int? sdkVersion,
    bool? rootAvailable,
    bool? adbEnabled,
  }) {
    return SecurityStatus(
      selinuxMode: _nonEmpty(selinuxMode),
      verifiedBoot: _nonEmpty(verifiedBoot),
      securityPatch: _nonEmpty(securityPatch),
      buildFingerprint: _nonEmpty(buildFingerprint),
      sdkVersion: sdkVersion,
      rootAvailable: rootAvailable,
      adbEnabled: adbEnabled,
    );
  }

  static String? _nonEmpty(String? s) {
    if (s == null) return null;
    final t = s.trim();
    return t.isEmpty || t == 'unknown' ? null : t;
  }
}
