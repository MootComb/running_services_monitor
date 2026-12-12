part of 'jobs_bloc.dart';

@freezed
sealed class JobsState with _$JobsState {
  const factory JobsState.initial() = _Initial;
  const factory JobsState.loading() = _Loading;
  const factory JobsState.loaded({required List<JobInfo> jobs}) = _Loaded;
  const factory JobsState.error({required String message}) = _Error;
}
