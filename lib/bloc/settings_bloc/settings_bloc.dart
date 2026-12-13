import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:running_services_monitor/core/utils/log_helper.dart';
import 'package:running_services_monitor/models/app_settings.dart';
import 'package:running_services_monitor/services/autokill_channel.dart';

part 'settings_event.dart';
part 'settings_state.dart';
part 'settings_bloc.freezed.dart';
part 'settings_bloc.g.dart';

@lazySingleton
class SettingsBloc extends HydratedBloc<SettingsEvent, SettingsState> {
  SettingsBloc() : super(SettingsState(settings: const AppSettings())) {
    on<_SetAutoRefreshEnabled>(_onSetAutoRefreshEnabled);
    on<_SetAutoRefreshInterval>(_onSetAutoRefreshInterval);
    on<_SetAppControlMode>(_onSetAppControlMode);
    on<_SetShowConfirmations>(_onSetShowConfirmations);
    on<_SetShowSection>(_onSetShowSection);
    on<_SetPeriodicAutokillEnabled>(_onSetPeriodicAutokillEnabled);
    on<_SetPeriodicAutokillInterval>(_onSetPeriodicAutokillInterval);
  }

  Future<void> _onSetAutoRefreshEnabled(_SetAutoRefreshEnabled event, Emitter<SettingsState> emit) async {
    emit(state.copyWith(settings: state.settings.copyWith(autoRefreshEnabled: event.value)));
  }

  Future<void> _onSetAutoRefreshInterval(_SetAutoRefreshInterval event, Emitter<SettingsState> emit) async {
    emit(state.copyWith(settings: state.settings.copyWith(autoRefreshInterval: event.value)));
  }

  Future<void> _onSetAppControlMode(_SetAppControlMode event, Emitter<SettingsState> emit) async {
    emit(state.copyWith(settings: state.settings.copyWith(appControlMode: event.mode)));
  }

  Future<void> _onSetShowConfirmations(_SetShowConfirmations event, Emitter<SettingsState> emit) async {
    emit(state.copyWith(settings: state.settings.copyWith(showConfirmations: event.value)));
  }

  Future<void> _onSetShowSection(_SetShowSection event, Emitter<SettingsState> emit) async {
    final s = state.settings;
    final next = switch (event.section) {
      'tree' => s.copyWith(showProcessTree: event.value),
      'wakelocks' => s.copyWith(showWakelocks: event.value),
      'jobs' => s.copyWith(showJobs: event.value),
      'persistence' => s.copyWith(showPersistence: event.value),
      'security' => s.copyWith(showSecurity: event.value),
      'network' => s.copyWith(showNetwork: event.value),
      'timeline' => s.copyWith(showTimeline: event.value),
      _ => s,
    };
    emit(state.copyWith(settings: next));
  }

  Future<void> _onSetPeriodicAutokillEnabled(_SetPeriodicAutokillEnabled event, Emitter<SettingsState> emit) async {
    emit(state.copyWith(settings: state.settings.copyWith(periodicAutokillEnabled: event.value)));
    await AutokillChannel.configurePeriodic(event.value, state.settings.periodicAutokillIntervalMinutes);
  }

  Future<void> _onSetPeriodicAutokillInterval(_SetPeriodicAutokillInterval event, Emitter<SettingsState> emit) async {
    emit(state.copyWith(settings: state.settings.copyWith(periodicAutokillIntervalMinutes: event.minutes)));
    await AutokillChannel.configurePeriodic(state.settings.periodicAutokillEnabled, event.minutes);
  }

  @override
  SettingsState? fromJson(Map<String, dynamic> json) {
    try {
      return SettingsState.fromJson(json);
    } catch (e, s) {
      logError(e, s);
      return null;
    }
  }

  @override
  Map<String, dynamic>? toJson(SettingsState state) => state.toJson();
}
