import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:running_services_monitor/services/timeline_service.dart';
import 'package:running_services_monitor/core/utils/log_helper.dart';
import 'package:running_services_monitor/models/job_info.dart';
import 'package:running_services_monitor/services/jobs_service.dart';

part 'jobs_event.dart';
part 'jobs_state.dart';
part 'jobs_bloc.freezed.dart';

@lazySingleton
class JobsBloc extends Bloc<JobsEvent, JobsState> {
  final JobsService _service;
  final TimelineService _timeline;
  JobsBloc(this._service, this._timeline) : super(const JobsState.initial()) {
    on<_Load>(_onLoad);
  }

  Future<void> _onLoad(_Load event, Emitter<JobsState> emit) async {
    emit(const JobsState.loading());
    try {
      final list = await _service.listJobs();
      for (final j in list) {
        _timeline.addJob(packageName: j.packageName, detail: j.service);
      }
      emit(JobsState.loaded(jobs: list));
    } catch (e, s) {
      logError(e, s);
      emit(const JobsState.error(message: 'error'));
    }
  }
}
