import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:running_services_monitor/core/utils/log_helper.dart';
import 'package:running_services_monitor/models/linux_process_info.dart';
import 'package:running_services_monitor/services/linux_process_service.dart';

part 'process_tree_event.dart';
part 'process_tree_state.dart';
part 'process_tree_bloc.freezed.dart';

@lazySingleton
class ProcessTreeBloc extends Bloc<ProcessTreeEvent, ProcessTreeState> {
  final LinuxProcessService _service;
  ProcessTreeBloc(this._service) : super(const ProcessTreeState.initial()) {
    on<_Load>(_onLoad);
    on<_Clear>(_onClear);
  }

  Future<void> _onLoad(_Load event, Emitter<ProcessTreeState> emit) async {
    emit(const ProcessTreeState.loading());
    try {
      final procs = await _service.listProcesses();
      final tree = await _service.buildTree();
      emit(ProcessTreeState.loaded(processes: procs, tree: tree));
    } catch (e, s) {
      logError(e, s);
      emit(const ProcessTreeState.error(message: 'error'));
    }
  }

  Future<void> _onClear(_Clear event, Emitter<ProcessTreeState> emit) async {
    emit(const ProcessTreeState.initial());
  }
}
