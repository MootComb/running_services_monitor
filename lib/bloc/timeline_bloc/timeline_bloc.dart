import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:running_services_monitor/models/timeline_event.dart';
import 'package:running_services_monitor/services/timeline_service.dart';

part 'timeline_event.dart';
part 'timeline_state.dart';
part 'timeline_bloc.freezed.dart';

@lazySingleton
class TimelineBloc extends Bloc<TimelineBlocEvent, TimelineState> {
  final TimelineService _service;
  TimelineBloc(this._service) : super(const TimelineState.initial()) {
    on<_Load>(_onLoad);
    on<_Clear>(_onClear);
  }

  Future<void> _onLoad(_Load event, Emitter<TimelineState> emit) async {
    emit(TimelineState.loaded(events: _service.events));
  }

  Future<void> _onClear(_Clear event, Emitter<TimelineState> emit) async {
    _service.clear();
    emit(const TimelineState.loaded(events: []));
  }
}
