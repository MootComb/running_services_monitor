part of 'process_tree_bloc.dart';

@freezed
sealed class ProcessTreeEvent with _$ProcessTreeEvent {
  const factory ProcessTreeEvent.load() = _Load;
  const factory ProcessTreeEvent.clear() = _Clear;
}
