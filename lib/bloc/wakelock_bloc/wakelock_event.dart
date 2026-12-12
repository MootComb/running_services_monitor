part of 'wakelock_bloc.dart';

@freezed
sealed class WakelockEvent with _$WakelockEvent {
  const factory WakelockEvent.load() = _Load;
}
