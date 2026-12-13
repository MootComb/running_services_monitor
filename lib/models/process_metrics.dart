import 'package:freezed_annotation/freezed_annotation.dart';

part 'process_metrics.freezed.dart';
part 'process_metrics.g.dart';

@freezed
abstract class ProcessMetrics with _$ProcessMetrics {
  const factory ProcessMetrics({
    required int pid,
    double? cpuPercent,
    double? ioReadBytes,
    double? ioWriteBytes,
    double? rssKb,
    double? pssKb,
    double? batteryMah,
    DateTime? measuredAt,
  }) = _ProcessMetrics;

  factory ProcessMetrics.fromJson(Map<String, dynamic> json) => _$ProcessMetricsFromJson(json);
}
