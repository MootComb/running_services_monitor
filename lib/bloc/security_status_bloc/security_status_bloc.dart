import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:running_services_monitor/core/utils/log_helper.dart';
import 'package:running_services_monitor/models/security_status.dart';
import 'package:running_services_monitor/services/security_status_service.dart';

part 'security_status_event.dart';
part 'security_status_state.dart';
part 'security_status_bloc.freezed.dart';

@lazySingleton
class SecurityStatusBloc extends Bloc<SecurityStatusEvent, SecurityStatusState> {
  final SecurityStatusService _service;
  SecurityStatusBloc(this._service) : super(const SecurityStatusState.initial()) {
    on<_Load>(_onLoad);
  }

  Future<void> _onLoad(_Load event, Emitter<SecurityStatusState> emit) async {
    emit(const SecurityStatusState.loading());
    try {
      final status = await _service.fetchStatus();
      emit(SecurityStatusState.loaded(status: status));
    } catch (e, s) {
      logError(e, s);
      emit(const SecurityStatusState.error(message: 'error'));
    }
  }
}
