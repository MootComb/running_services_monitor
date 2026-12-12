import 'package:running_services_monitor/models/persistence_entry.dart';

class PersistenceParser {
  static final _receiverLine = RegExp(r'^\s*([\w.]+)/([\w.$]+)\s+filter');
  static final _serviceLine = RegExp(r'^\s*Service\s+([\w.]+)/([\w.$]+)');

  static List<PersistenceEntry> parseDumpsysActivity(String output) {
    final result = <PersistenceEntry>[];
    var section = '';
    for (final raw in output.split('\n')) {
      final line = raw.trimRight();
      if (line.contains('Broadcast Resolvers') || line.contains('Receiver Resolver Table')) {
        section = 'receiver';
        continue;
      }
      if (line.contains('Service Resolver Table')) {
        section = 'service';
        continue;
      }
      if (section == 'receiver') {
        final m = _receiverLine.firstMatch(line);
        if (m != null) {
          result.add(PersistenceEntry(
            packageName: m.group(1) ?? '',
            type: PersistenceType.bootReceiver,
            component: m.group(2),
          ));
        }
      } else if (section == 'service') {
        final m = _serviceLine.firstMatch(line);
        if (m != null) {
          result.add(PersistenceEntry(
            packageName: m.group(1) ?? '',
            type: PersistenceType.service,
            component: m.group(2),
          ));
        }
      }
    }
    return result;
  }
}
