part of 'security_status_bloc.dart';

@freezed
sealed class SecurityStatusEvent with _$SecurityStatusEvent {
  const factory SecurityStatusEvent.load() = _Load;
}
