import 'package:freezed_annotation/freezed_annotation.dart';

part 'wakelock_info.freezed.dart';
part 'wakelock_info.g.dart';

@freezed
abstract class WakelockInfo with _$WakelockInfo {
  const factory WakelockInfo({
    required String name,
    String? ownerPid,
    String? ownerUid,
    @Default(false) bool isHeld,
    int? heldMs,
    int? totalTimeMs,
    int? count,
    String? type,
    String? packageName,
  }) = _WakelockInfo;

  factory WakelockInfo.fromJson(Map<String, dynamic> json) => _$WakelockInfoFromJson(json);
}
