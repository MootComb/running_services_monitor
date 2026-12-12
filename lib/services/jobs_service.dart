import 'package:injectable/injectable.dart';
import 'package:running_services_monitor/models/job_info.dart';
import 'package:running_services_monitor/parsers/jobs_parser.dart';
import 'package:running_services_monitor/services/shizuku_service.dart';

@lazySingleton
class JobsService {
  final ShizukuService _shizuku;
  JobsService(this._shizuku);

  Future<List<JobInfo>> listJobs() async {
    final out = await _shizuku.executeCommand('dumpsys jobscheduler', logCommand: false) ?? '';
    return JobsParser.parseDumpsysJobscheduler(out);
  }
}
