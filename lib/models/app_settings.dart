import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_settings.freezed.dart';
part 'app_settings.g.dart';

enum AppControlMode { off, top, tab }

enum AutokillMode { blacklist, allExceptWhitelist }

@freezed
abstract class AppSettings with _$AppSettings {
  const factory AppSettings({
    @Default(Duration(seconds: 3)) Duration autoRefreshInterval,
    @Default(false) bool autoRefreshEnabled,
    @Default(AppControlMode.tab) AppControlMode appControlMode,
    @Default(true) bool showProcessTree,
    @Default(true) bool showWakelocks,
    @Default(true) bool showJobs,
    @Default(true) bool showPersistence,
    @Default(true) bool showSecurity,
    @Default(true) bool showNetwork,
    @Default(true) bool showTimeline,
    @Default(true) bool showConfirmations,
    @Default(true) bool showSnackBars,
    @Default(true) bool showDeviceMemory,
    @Default(true) bool alwaysShowFiltered,
    @Default(AutokillMode.blacklist) AutokillMode autokillMode,
    @Default(['search', 'refresh', 'autokill', 'filter', 'monitor', 'settings']) List<String> toolbarActions,
    @Default([]) List<String> toolbarHidden,
    @Default(false) bool periodicAutokillEnabled,
    @Default(Duration(minutes: 1)) Duration periodicAutokillInterval,
  }) = _AppSettings;

  factory AppSettings.fromJson(Map<String, dynamic> json) => _$AppSettingsFromJson(json);
}
