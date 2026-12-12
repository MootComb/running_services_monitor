import 'package:injectable/injectable.dart';
import 'package:running_services_monitor/models/persistence_entry.dart';
import 'package:running_services_monitor/parsers/persistence_parser.dart';
import 'package:running_services_monitor/services/shizuku_service.dart';

@lazySingleton
class PersistenceService {
  final ShizukuService _shizuku;
  PersistenceService(this._shizuku);

  Future<List<PersistenceEntry>> listPersistence() async {
    final out = await _shizuku.executeCommand('dumpsys activity intents', logCommand: false) ?? '';
    return PersistenceParser.parseDumpsysActivity(out);
  }
}
