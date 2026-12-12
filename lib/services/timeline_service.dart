import 'package:injectable/injectable.dart';
import 'package:running_services_monitor/models/timeline_event.dart';

@lazySingleton
class TimelineService {
  final List<TimelineEvent> _events = [];

  void add(TimelineEvent event) {
    _events.insert(0, event);
    if (_events.length > 500) _events.removeRange(500, _events.length);
  }

  List<TimelineEvent> get events => List.unmodifiable(_events);

  void clear() => _events.clear();
}
