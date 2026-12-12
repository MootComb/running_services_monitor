part of 'security_status_bloc.dart';

@freezed
sealed class SecurityStatusState with _$SecurityStatusState {
  const factory SecurityStatusState.initial() = _Initial;
  const factory SecurityStatusState.loading() = _Loading;
  const factory SecurityStatusState.loaded({required SecurityStatus status}) = _Loaded;
  const factory SecurityStatusState.error({required String message}) = _Error;
}
