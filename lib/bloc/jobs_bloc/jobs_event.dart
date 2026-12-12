part of 'jobs_bloc.dart';

@freezed
sealed class JobsEvent with _$JobsEvent {
  const factory JobsEvent.load() = _Load;
}
