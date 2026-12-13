import 'package:freezed_annotation/freezed_annotation.dart';

part 'security_status.freezed.dart';
part 'security_status.g.dart';

@freezed
abstract class SecurityStatus with _$SecurityStatus {
  const factory SecurityStatus({
    String? selinuxMode,
    String? verifiedBoot,
    bool? rootAvailable,
    bool? adbEnabled,
    String? securityPatch,
    String? buildFingerprint,
    int? sdkVersion,
  }) = _SecurityStatus;

  factory SecurityStatus.fromJson(Map<String, dynamic> json) => _$SecurityStatusFromJson(json);
}
