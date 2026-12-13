import 'package:freezed_annotation/freezed_annotation.dart';

part 'linux_process_info.freezed.dart';
part 'linux_process_info.g.dart';

@freezed
abstract class LinuxProcessInfo with _$LinuxProcessInfo {
  const factory LinuxProcessInfo({
    required int pid,
    required int ppid,
    required int uid,
    required String user,
    required String name,
    String? cmdline,
    String? exePath,
    String? state,
    int? oomScoreAdj,
    double? rssKb,
    double? pssKb,
    String? packageName,
    int? startTimeTicks,
    int? uptimeTicks,
    DateTime? startTime,
  }) = _LinuxProcessInfo;

  factory LinuxProcessInfo.fromJson(Map<String, dynamic> json) => _$LinuxProcessInfoFromJson(json);
}
