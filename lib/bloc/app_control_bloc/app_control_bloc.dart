import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:running_services_monitor/core/utils/log_helper.dart';
import 'package:running_services_monitor/services/app_control_service.dart';

part 'app_control_event.dart';
part 'app_control_state.dart';
part 'app_control_bloc.freezed.dart';

@injectable
class AppControlBloc extends Bloc<AppControlEvent, AppControlState> {
  final AppControlService service;

  AppControlBloc(this.service) : super(const AppControlState.initial()) {
    on<_Disable>(_onDisable);
    on<_Enable>(_onEnable);
    on<_Freeze>(_onFreeze);
    on<_Unfreeze>(_onUnfreeze);
    on<_Uninstall>(_onUninstall);
    on<_GrantPermission>(_onGrantPermission);
    on<_RevokePermission>(_onRevokePermission);
    on<_SetAppOp>(_onSetAppOp);
    on<_Reset>(_onReset);
  }

  Future<void> _onDisable(_Disable event, Emitter<AppControlState> emit) async {
    emit(const AppControlState.running());
    try {
      final ok = await service.disable(event.packageName);
      emit(ok ? AppControlState.success(action: 'disabled', packageName: event.packageName) : const AppControlState.error(message: 'failed'));
    } catch (e, s) {
      logError(e, s);
      emit(const AppControlState.error(message: 'error'));
    }
  }

  Future<void> _onEnable(_Enable event, Emitter<AppControlState> emit) async {
    emit(const AppControlState.running());
    try {
      final ok = await service.enable(event.packageName);
      emit(ok ? AppControlState.success(action: 'enabled', packageName: event.packageName) : const AppControlState.error(message: 'failed'));
    } catch (e, s) {
      logError(e, s);
      emit(const AppControlState.error(message: 'error'));
    }
  }

  Future<void> _onFreeze(_Freeze event, Emitter<AppControlState> emit) async {
    emit(const AppControlState.running());
    try {
      final ok = await service.freeze(event.packageName);
      emit(ok ? AppControlState.success(action: 'frozen', packageName: event.packageName) : const AppControlState.error(message: 'failed'));
    } catch (e, s) {
      logError(e, s);
      emit(const AppControlState.error(message: 'error'));
    }
  }

  Future<void> _onUnfreeze(_Unfreeze event, Emitter<AppControlState> emit) async {
    emit(const AppControlState.running());
    try {
      final ok = await service.unfreeze(event.packageName);
      emit(ok ? AppControlState.success(action: 'unfrozen', packageName: event.packageName) : const AppControlState.error(message: 'failed'));
    } catch (e, s) {
      logError(e, s);
      emit(const AppControlState.error(message: 'error'));
    }
  }

  Future<void> _onUninstall(_Uninstall event, Emitter<AppControlState> emit) async {
    emit(const AppControlState.running());
    try {
      final ok = event.keepData ? await service.uninstallKeepData(event.packageName) : await service.uninstallForUser(event.packageName);
      emit(ok ? AppControlState.success(action: 'uninstalled', packageName: event.packageName) : const AppControlState.error(message: 'failed'));
    } catch (e, s) {
      logError(e, s);
      emit(const AppControlState.error(message: 'error'));
    }
  }

  Future<void> _onGrantPermission(_GrantPermission event, Emitter<AppControlState> emit) async {
    emit(const AppControlState.running());
    try {
      final ok = await service.grantPermission(event.packageName, event.permission);
      emit(ok ? AppControlState.success(action: 'granted', packageName: event.packageName) : const AppControlState.error(message: 'failed'));
    } catch (e, s) {
      logError(e, s);
      emit(const AppControlState.error(message: 'error'));
    }
  }

  Future<void> _onRevokePermission(_RevokePermission event, Emitter<AppControlState> emit) async {
    emit(const AppControlState.running());
    try {
      final ok = await service.revokePermission(event.packageName, event.permission);
      emit(ok ? AppControlState.success(action: 'revoked', packageName: event.packageName) : const AppControlState.error(message: 'failed'));
    } catch (e, s) {
      logError(e, s);
      emit(const AppControlState.error(message: 'error'));
    }
  }

  Future<void> _onSetAppOp(_SetAppOp event, Emitter<AppControlState> emit) async {
    emit(const AppControlState.running());
    try {
      final ok = await service.setAppOp(event.packageName, event.op, event.mode);
      emit(ok ? AppControlState.success(action: 'appop', packageName: event.packageName) : const AppControlState.error(message: 'failed'));
    } catch (e, s) {
      logError(e, s);
      emit(const AppControlState.error(message: 'error'));
    }
  }

  Future<void> _onReset(_Reset event, Emitter<AppControlState> emit) async {
    emit(const AppControlState.initial());
  }
}
