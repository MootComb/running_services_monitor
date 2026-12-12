part of 'settings_bloc.dart';

@freezed
sealed class SettingsEvent with _$SettingsEvent {
  const factory SettingsEvent.setAutoRefreshInterval(Duration interval) = _SetAutoRefreshInterval;
  const factory SettingsEvent.setAutoRefreshEnabled(bool enabled) = _SetAutoRefreshEnabled;
  const factory SettingsEvent.setAppControlInDetails(bool value) = _SetAppControlInDetails;
  const factory SettingsEvent.setShowSection(String section, bool value) = _SetShowSection;
}
