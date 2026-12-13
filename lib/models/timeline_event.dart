import 'package:freezed_annotation/freezed_annotation.dart';

part 'timeline_event.freezed.dart';
part 'timeline_event.g.dart';

enum TimelineEventType { processStart, processStop, serviceStart, serviceStop, wakelock, job, network, persistence, security }

@freezed
abstract class TimelineEventModel with _$TimelineEventModel {
  const factory TimelineEventModel({
    required DateTime timestamp,
    required TimelineEventType type,
    required String packageName,
    String? detail,
    int? pid,
    int? uid,
  }) = _TimelineEventModel;

  factory TimelineEventModel.fromJson(Map<String, dynamic> json) => _$TimelineEventModelFromJson(json);
}
