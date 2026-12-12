part of 'app_filter_bloc.dart';

@freezed
sealed class AppFilterEvent with _$AppFilterEvent {
  const factory AppFilterEvent.setMode(String packageName, AppFilterMode mode) = _SetMode;
  const factory AppFilterEvent.remove(String packageName) = _Remove;
  const factory AppFilterEvent.clear() = _Clear;
}
