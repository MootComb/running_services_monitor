part of 'timeline_bloc.dart';

@freezed
sealed class TimelineBlocEvent with _$TimelineBlocEvent {
  const factory TimelineBlocEvent.load() = _Load;
  const factory TimelineBlocEvent.clear() = _Clear;
}
