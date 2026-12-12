import 'package:injectable/injectable.dart';
import 'package:running_services_monitor/models/app_filter_entry.dart';
import 'package:running_services_monitor/models/service_info.dart';
import 'package:running_services_monitor/services/process_service.dart';

@lazySingleton
class AutokillService {
  final ProcessService _processService;

  AutokillService(this._processService);

  Future<int> killAllExcept(List<AppProcessInfo> apps, Map<String, AppFilterEntry> filter) async {
    var killed = 0;
    for (final app in apps) {
      if (app.isCoreApp) continue;
      final entry = filter[app.packageName];
      if (entry?.mode == AppFilterMode.whitelist) continue;
      if (entry?.mode == AppFilterMode.blacklist) {
        await _processService.stopService(app.packageName);
        killed++;
        continue;
      }
    }
    return killed;
  }
}
