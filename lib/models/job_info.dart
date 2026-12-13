import 'package:freezed_annotation/freezed_annotation.dart';

part 'job_info.freezed.dart';
part 'job_info.g.dart';

@freezed
abstract class JobInfo with _$JobInfo {
  const factory JobInfo({
    required String packageName,
    required int jobId,
    String? service,
    String? sourceUid,
    @Default(false) bool isPeriodic,
    int? intervalMs,
    String? lastRunTime,
    String? nextRunTime,
    String? sourcePackage,
    @Default(false) bool isRunning,
  }) = _JobInfo;

  factory JobInfo.fromJson(Map<String, dynamic> json) => _$JobInfoFromJson(json);
}
