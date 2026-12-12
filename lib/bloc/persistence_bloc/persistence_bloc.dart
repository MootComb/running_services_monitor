import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:running_services_monitor/core/utils/log_helper.dart';
import 'package:running_services_monitor/models/persistence_entry.dart';
import 'package:running_services_monitor/services/persistence_service.dart';

part 'persistence_event.dart';
part 'persistence_state.dart';
part 'persistence_bloc.freezed.dart';

@lazySingleton
class PersistenceBloc extends Bloc<PersistenceEvent, PersistenceState> {
  final PersistenceService _service;
  PersistenceBloc(this._service) : super(const PersistenceState.initial()) {
    on<_Load>(_onLoad);
  }

  Future<void> _onLoad(_Load event, Emitter<PersistenceState> emit) async {
    emit(const PersistenceState.loading());
    try {
      final list = await _service.listPersistence();
      emit(PersistenceState.loaded(entries: list));
    } catch (e, s) {
      logError(e, s);
      emit(const PersistenceState.error(message: 'error'));
    }
  }
}
