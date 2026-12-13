import 'package:running_services_monitor/models/job_info.dart';

class JobsParser {
  static final _jobStart = RegExp(r'^\s*JOB #([a-z0-9]+/)?(\d+):\s*(.+)$');
  static final _pkgLine = RegExp(r'Package:\s*(\S+)');
  static final _serviceLine = RegExp(r'Service:\s*(\S+)');
  static final _sourceLine = RegExp(r'sourceUid:\s*(\d+)');
  static final _periodicLine = RegExp(r'periodic.*?interval\s+(\d+)(ms|s)?');

  static List<JobInfo> parseDumpsysJobscheduler(String output) {
    final result = <JobInfo>[];
    String? pkg;
    int? jobId;
    String? service;
    String? sourceUid;
    bool isPeriodic = false;
    int? intervalMs;
    for (final raw in output.split('\n')) {
      final line = raw.trimRight();
      final startM = _jobStart.firstMatch(line);
      if (startM != null) {
        if (jobId != null) {
          result.add(JobInfo(
            packageName: pkg ?? '?',
            jobId: jobId,
            service: service,
            sourceUid: sourceUid,
            isPeriodic: isPeriodic,
            intervalMs: intervalMs,
          ));
        }
        jobId = int.tryParse(startM.group(2) ?? '');
        pkg = null;
        service = null;
        sourceUid = null;
        isPeriodic = false;
        intervalMs = null;
        continue;
      }
      final pkgM = _pkgLine.firstMatch(line);
      if (pkgM != null) { pkg = pkgM.group(1); continue; }
      final svcM = _serviceLine.firstMatch(line);
      if (svcM != null) { service = svcM.group(1); continue; }
      final srcM = _sourceLine.firstMatch(line);
      if (srcM != null) { sourceUid = srcM.group(1); continue; }
      final per = _periodicLine.firstMatch(line);
      if (per != null) {
        isPeriodic = true;
        final n = int.tryParse(per.group(1) ?? '') ?? 0;
        intervalMs = per.group(2) == 's' ? n * 1000 : n;
      }
    }
    if (jobId != null) {
      result.add(JobInfo(packageName: pkg ?? '?', jobId: jobId, service: service, sourceUid: sourceUid, isPeriodic: isPeriodic, intervalMs: intervalMs));
    }
    return result;
  }
}
