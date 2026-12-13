import 'package:injectable/injectable.dart';
import 'package:running_services_monitor/core/utils/log_helper.dart';
import 'package:running_services_monitor/models/wakelock_info.dart';
import 'package:running_services_monitor/parsers/wakelock_parser.dart';
import 'package:running_services_monitor/services/shizuku_service.dart';

@lazySingleton
class WakelockService {
  final ShizukuService _shizuku;
  WakelockService(this._shizuku);

  Future<List<WakelockInfo>> listWakelocks() async {
    final out = await _shizuku.executeCommand('dumpsys power', logCommand: false) ?? '';
    final list = WakelockParser.parseDumpsysPower(out);
    logInfo('wakelock: rawLen=${out.length} count=${list.length}');
    return list;
  }
}
