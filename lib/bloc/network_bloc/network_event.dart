part of 'network_bloc.dart';

@freezed
sealed class NetworkEvent with _$NetworkEvent {
  const factory NetworkEvent.load() = _Load;
}
