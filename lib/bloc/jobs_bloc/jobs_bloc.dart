import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:running_services_monitor/core/utils/log_helper.dart';
import 'package:running_services_monitor/models/job_info.dart';
import 'package:running_services_monitor/services/jobs_service.dart';

part 'jobs_event.dart';
part 'jobs_state.dart';
part 'jobs_bloc.freezed.dart';

@lazySingleton
class JobsBloc extends Bloc<JobsEvent, JobsState> {
  final JobsService _service;
  JobsBloc(this._service) : super(const JobsState.initial()) {
    on<_Load>(_onLoad);
  }

  Future<void> _onLoad(_Load event, Emitter<JobsState> emit) async {
    emit(const JobsState.loading());
    try {
      final list = await _service.listJobs();
      emit(JobsState.loaded(jobs: list));
    } catch (e, s) {
      logError(e, s);
      emit(const JobsState.error(message: 'error'));
    }
  }
}
