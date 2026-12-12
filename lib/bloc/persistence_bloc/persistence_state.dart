part of 'persistence_bloc.dart';

@freezed
sealed class PersistenceState with _$PersistenceState {
  const factory PersistenceState.initial() = _Initial;
  const factory PersistenceState.loading() = _Loading;
  const factory PersistenceState.loaded({required List<PersistenceEntry> entries}) = _Loaded;
  const factory PersistenceState.error({required String message}) = _Error;
}
