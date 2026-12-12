part of 'timeline_bloc.dart';

@freezed
sealed class TimelineState with _$TimelineState {
  const factory TimelineState.initial() = _Initial;
  const factory TimelineState.loaded({required List<TimelineEventModel> events}) = _Loaded;
}
