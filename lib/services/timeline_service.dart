import 'package:injectable/injectable.dart';
import 'package:running_services_monitor/models/timeline_event.dart';

@lazySingleton
class TimelineService {
  final List<TimelineEventModel> _events = [];

  void add(TimelineEventModel event) {
    _events.insert(0, event);
    if (_events.length > 500) _events.removeRange(500, _events.length);
  }

  void addProcessStart({required String packageName, int? pid, int? uid}) =>
      add(TimelineEventModel(timestamp: DateTime.now(), type: TimelineEventType.processStart, packageName: packageName, pid: pid, uid: uid));

  void addProcessStop({required String packageName, int? pid}) =>
      add(TimelineEventModel(timestamp: DateTime.now(), type: TimelineEventType.processStop, packageName: packageName, pid: pid));

  void addWakelock({required String packageName, String? detail}) =>
      add(TimelineEventModel(timestamp: DateTime.now(), type: TimelineEventType.wakelock, packageName: packageName, detail: detail));

  void addNetwork({required String packageName, String? detail}) =>
      add(TimelineEventModel(timestamp: DateTime.now(), type: TimelineEventType.network, packageName: packageName, detail: detail));

  void addJob({required String packageName, String? detail}) =>
      add(TimelineEventModel(timestamp: DateTime.now(), type: TimelineEventType.job, packageName: packageName, detail: detail));

  void addPersistence({required String packageName, String? detail}) =>
      add(TimelineEventModel(timestamp: DateTime.now(), type: TimelineEventType.persistence, packageName: packageName, detail: detail));

  List<TimelineEventModel> get events => List.unmodifiable(_events);

  void clear() => _events.clear();
}
