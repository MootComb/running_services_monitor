import 'package:running_services_monitor/models/job_info.dart';

class JobsParser {
  static final _jobStart = RegExp(r'^\s*JOB #([^:]+):\s*(\d+)\s+(.+)$');
  static final _serviceLine = RegExp(r'Service:\s*(\S+)');
  static final _sourceLine = RegExp(r'Source:\s*uid=(\d+)\s+user=\d+\s+pkg=(\S+)');
  static final _periodicLine = RegExp(r'PERIODIC:\s*interval=\+?(\d+)d(\d+)h(\d+)m(\d+)s');
  static final _readyLine = RegExp(r'Ready:\s*(\w+)');

  static List<JobInfo> parseDumpsysJobscheduler(String output) {
    final result = <JobInfo>[];
    int? jobId;
    String? uidStr;
    String? pkg;
    String? service;
    String? sourcePkg;
    String? sourceUid;
    bool isPeriodic = false;
    int? intervalMs;
    bool isRunning = false;

    void flush() {
      if (jobId != null) {
        result.add(JobInfo(
          packageName: sourcePkg ?? pkg ?? 'android',
          jobId: jobId!,
          service: service,
          sourceUid: sourceUid ?? uidStr,
          isPeriodic: isPeriodic,
          intervalMs: intervalMs,
          isRunning: isRunning,
        ));
      }
      jobId = null;
      uidStr = null;
      pkg = null;
      service = null;
      sourcePkg = null;
      sourceUid = null;
      isPeriodic = false;
      intervalMs = null;
      isRunning = false;
    }

    for (final raw in output.split('\n')) {
      final line = raw.trimRight();
      final startM = _jobStart.firstMatch(line);
      if (startM != null) {
        flush();
        uidStr = startM.group(1);
        jobId = int.tryParse(startM.group(2) ?? '');
        final rest = startM.group(3) ?? '';
        final slash = rest.indexOf('/');
        if (slash != -1) {
          pkg = rest.substring(0, slash);
          service = rest.substring(slash + 1);
        } else {
          pkg = rest;
        }
        continue;
      }
      if (jobId == null) continue;
      final svcM = _serviceLine.firstMatch(line);
      if (svcM != null) { service = svcM.group(1); continue; }
      final srcM = _sourceLine.firstMatch(line);
      if (srcM != null) { sourceUid = srcM.group(1); sourcePkg = srcM.group(2); continue; }
      final perM = _periodicLine.firstMatch(line);
      if (perM != null) {
        isPeriodic = true;
        final d = int.tryParse(perM.group(1) ?? '') ?? 0;
        final h = int.tryParse(perM.group(2) ?? '') ?? 0;
        final mi = int.tryParse(perM.group(3) ?? '') ?? 0;
        final s = int.tryParse(perM.group(4) ?? '') ?? 0;
        intervalMs = ((d * 86400 + h * 3600 + mi * 60 + s) * 1000);
        continue;
      }
      final readyM = _readyLine.firstMatch(line);
      if (readyM != null) { isRunning = readyM.group(1) == 'true'; continue; }
    }
    flush();
    return result;
  }
}
