import 'package:freezed_annotation/freezed_annotation.dart';

part 'linux_process_info.freezed.dart';

@freezed
abstract class LinuxProcessInfo with _$LinuxProcessInfo {
  const factory LinuxProcessInfo({
    required int pid,
    required int ppid,
    required int uid,
    required String user,
    required String name,
    String? state,
    String? cmdline,
    String? exePath,
    int? oomScoreAdj,
    int? startTimeTicks,
    @Default(false) bool isSuspicious,
    String? suspiciousReason,
    @Default([]) List<DateTime> restartHistory,
    @Default(0) int networkConnectionCount,
  }) = _LinuxProcessInfo;
}
