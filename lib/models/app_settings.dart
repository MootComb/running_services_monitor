import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_settings.freezed.dart';
part 'app_settings.g.dart';

@freezed
abstract class AppSettings with _$AppSettings {
  const factory AppSettings({
    @Default(Duration(seconds: 3)) Duration autoRefreshInterval,
    @Default(false) bool autoRefreshEnabled,
    @Default(true) bool appControlInDetails,
    @Default(true) bool showProcessTree,
    @Default(true) bool showWakelocks,
    @Default(true) bool showJobs,
    @Default(true) bool showPersistence,
    @Default(true) bool showSecurity,
    @Default(true) bool showNetwork,
    @Default(true) bool showTimeline,
  }) = _AppSettings;

  factory AppSettings.fromJson(Map<String, dynamic> json) => _$AppSettingsFromJson(json);
}
