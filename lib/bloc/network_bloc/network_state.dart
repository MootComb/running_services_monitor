part of 'network_bloc.dart';

@freezed
sealed class NetworkState with _$NetworkState {
  const factory NetworkState.initial() = _Initial;
  const factory NetworkState.loading() = _Loading;
  const factory NetworkState.loaded({required List<NetworkConnectionInfo> connections}) = _Loaded;
  const factory NetworkState.error({required String message}) = _Error;
}
