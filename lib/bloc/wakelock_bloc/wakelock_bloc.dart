import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:running_services_monitor/services/timeline_service.dart';
import 'package:running_services_monitor/core/utils/log_helper.dart';
import 'package:running_services_monitor/models/wakelock_info.dart';
import 'package:running_services_monitor/services/wakelock_service.dart';

part 'wakelock_event.dart';
part 'wakelock_state.dart';
part 'wakelock_bloc.freezed.dart';

@lazySingleton
class WakelockBloc extends Bloc<WakelockEvent, WakelockState> {
  final WakelockService _service;
  final TimelineService _timeline;
  WakelockBloc(this._service, this._timeline) : super(const WakelockState.initial()) {
    on<_Load>(_onLoad);
  }

  Future<void> _onLoad(_Load event, Emitter<WakelockState> emit) async {
    emit(const WakelockState.loading());
    try {
      final list = await _service.listWakelocks();
      for (final w in list.where((w) => w.isHeld)) {
        _timeline.addWakelock(packageName: w.name);
      }
      emit(WakelockState.loaded(wakelocks: list));
    } catch (e, s) {
      logError(e, s);
      emit(const WakelockState.error(message: 'error'));
    }
  }
}
