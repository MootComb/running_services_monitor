part of 'timeline_bloc.dart';

@freezed
sealed class TimelineEvent with _$TimelineEvent {
  const factory TimelineEvent.load() = _Load;
  const factory TimelineEvent.clear() = _Clear;
}
