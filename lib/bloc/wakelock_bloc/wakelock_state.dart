part of 'wakelock_bloc.dart';

@freezed
sealed class WakelockState with _$WakelockState {
  const factory WakelockState.initial() = _Initial;
  const factory WakelockState.loading() = _Loading;
  const factory WakelockState.loaded({required List<WakelockInfo> wakelocks}) = _Loaded;
  const factory WakelockState.error({required String message}) = _Error;
}
