import 'package:injectable/injectable.dart';
import 'package:running_services_monitor/models/timeline_event.dart';

@lazySingleton
class TimelineService {
  final List<TimelineEventModel> _events = [];

  void add(TimelineEventModel event) {
    _events.insert(0, event);
    if (_events.length > 500) _events.removeRange(500, _events.length);
  }

  List<TimelineEventModel> get events => List.unmodifiable(_events);

  void clear() => _events.clear();
}
