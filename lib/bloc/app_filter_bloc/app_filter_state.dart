part of 'app_filter_bloc.dart';

@freezed
abstract class AppFilterState with _$AppFilterState {
  const factory AppFilterState({@Default({}) Map<String, AppFilterEntry> entries}) = _AppFilterState;

  factory AppFilterState.fromJson(Map<String, dynamic> json) => _$AppFilterStateFromJson(json);
}
