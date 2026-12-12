import 'package:running_services_monitor/models/job_info.dart';

class JobsParser {
  static final _jobStart = RegExp(r'^\s*JOB #(\d+):\s*(.+)$');
  static final _pkgLine = RegExp(r'Package:\s*(\S+)');
  static final _serviceLine = RegExp(r'Service:\s*(\S+)');
  static final _sourceLine = RegExp(r'sourceUid:\s*(\d+)');

  static List<JobInfo> parseDumpsysJobscheduler(String output) {
    final result = <JobInfo>[];
    String? pkg;
    int? jobId;
    String? service;
    String? sourceUid;
    for (final raw in output.split('\n')) {
      final line = raw.trimRight();
      final startM = _jobStart.firstMatch(line);
      if (startM != null) {
        if (pkg != null && jobId != null) {
          result.add(JobInfo(packageName: pkg, jobId: jobId, service: service, sourceUid: sourceUid));
        }
        jobId = int.tryParse(startM.group(1) ?? '');
        pkg = null;
        service = null;
        sourceUid = null;
        continue;
      }
      final pkgM = _pkgLine.firstMatch(line);
      if (pkgM != null) { pkg = pkgM.group(1); continue; }
      final svcM = _serviceLine.firstMatch(line);
      if (svcM != null) { service = svcM.group(1); continue; }
      final srcM = _sourceLine.firstMatch(line);
      if (srcM != null) { sourceUid = srcM.group(1); continue; }
    }
    if (pkg != null && jobId != null) {
      result.add(JobInfo(packageName: pkg, jobId: jobId, service: service, sourceUid: sourceUid));
    }
    return result;
  }
}
