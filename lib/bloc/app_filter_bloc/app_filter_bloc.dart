import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:running_services_monitor/core/utils/log_helper.dart';
import 'package:running_services_monitor/models/app_filter_entry.dart';

part 'app_filter_event.dart';
part 'app_filter_state.dart';
part 'app_filter_bloc.freezed.dart';
part 'app_filter_bloc.g.dart';

@lazySingleton
class AppFilterBloc extends HydratedBloc<AppFilterEvent, AppFilterState> {
  AppFilterBloc() : super(const AppFilterState()) {
    on<_SetMode>(_onSetMode);
    on<_Remove>(_onRemove);
    on<_Clear>(_onClear);
  }

  void _onSetMode(_SetMode event, Emitter<AppFilterState> emit) {
    final next = Map<String, AppFilterEntry>.from(state.entries);
    if (event.mode == AppFilterMode.none) {
      next.remove(event.packageName);
    } else {
      next[event.packageName] = AppFilterEntry(packageName: event.packageName, mode: event.mode, addedAt: DateTime.now());
    }
    emit(state.copyWith(entries: next));
  }

  void _onRemove(_Remove event, Emitter<AppFilterState> emit) {
    final next = Map<String, AppFilterEntry>.from(state.entries)..remove(event.packageName);
    emit(state.copyWith(entries: next));
  }

  void _onClear(_Clear event, Emitter<AppFilterState> emit) {
    emit(state.copyWith(entries: const {}));
  }

  @override
  AppFilterState? fromJson(Map<String, dynamic> json) {
    try {
      return AppFilterState.fromJson(json);
    } catch (e, s) {
      logError(e, s);
      return null;
    }
  }

  @override
  Map<String, dynamic>? toJson(AppFilterState state) => state.toJson();
}
