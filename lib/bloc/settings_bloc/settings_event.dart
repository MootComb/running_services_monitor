part of 'settings_bloc.dart';

@freezed
sealed class SettingsEvent with _$SettingsEvent {
  const factory SettingsEvent.setAutoRefreshEnabled(bool value) = _SetAutoRefreshEnabled;
  const factory SettingsEvent.setAutoRefreshInterval(Duration value) = _SetAutoRefreshInterval;
  const factory SettingsEvent.setAppControlMode(AppControlMode mode) = _SetAppControlMode;
  const factory SettingsEvent.setShowConfirmations(bool value) = _SetShowConfirmations;
  const factory SettingsEvent.setShowSection(String section, bool value) = _SetShowSection;
  const factory SettingsEvent.setPeriodicAutokillEnabled(bool value) = _SetPeriodicAutokillEnabled;
  const factory SettingsEvent.setPeriodicAutokillInterval(Duration value) = _SetPeriodicAutokillInterval;
  const factory SettingsEvent.setShowSnackBars(bool value) = _SetShowSnackBars;
  const factory SettingsEvent.setShowDeviceMemory(bool value) = _SetShowDeviceMemory;
  const factory SettingsEvent.setAlwaysShowFiltered(bool value) = _SetAlwaysShowFiltered;
  const factory SettingsEvent.setAutokillMode(AutokillMode mode) = _SetAutokillMode;
  const factory SettingsEvent.setToolbarActions(List<String> actions) = _SetToolbarActions;
  const factory SettingsEvent.setToolbarHidden(List<String> hidden) = _SetToolbarHidden;
}
