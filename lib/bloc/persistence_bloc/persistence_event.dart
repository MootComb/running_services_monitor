part of 'persistence_bloc.dart';

@freezed
sealed class PersistenceEvent with _$PersistenceEvent {
  const factory PersistenceEvent.load() = _Load;
}
