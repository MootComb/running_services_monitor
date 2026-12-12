part of 'process_tree_bloc.dart';

@freezed
sealed class ProcessTreeState with _$ProcessTreeState {
  const factory ProcessTreeState.initial() = _Initial;
  const factory ProcessTreeState.loading() = _Loading;
  const factory ProcessTreeState.loaded({
    required List<LinuxProcessInfo> processes,
    required Map<int, List<LinuxProcessInfo>> tree,
  }) = _Loaded;
  const factory ProcessTreeState.error({required String message}) = _Error;
}
