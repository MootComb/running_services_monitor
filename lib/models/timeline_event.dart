import 'package:freezed_annotation/freezed_annotation.dart';

part 'timeline_event.freezed.dart';
part 'timeline_event.g.dart';

enum TimelineEventType { processStart, processStop, serviceStart, serviceStop, wakelock, job, network }

@freezed
abstract class TimelineEvent with _$TimelineEvent {
  const factory TimelineEvent({
    required DateTime timestamp,
    required TimelineEventType type,
    required String packageName,
    String? detail,
    int? pid,
    int? uid,
  }) = _TimelineEvent;

  factory TimelineEvent.fromJson(Map<String, dynamic> json) => _$TimelineEventFromJson(json);
}
