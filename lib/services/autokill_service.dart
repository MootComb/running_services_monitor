import 'package:injectable/injectable.dart';
import 'package:running_services_monitor/models/app_filter_entry.dart';
import 'package:running_services_monitor/models/app_settings.dart';
import 'package:running_services_monitor/models/service_info.dart';
import 'package:running_services_monitor/services/process_service.dart';

@lazySingleton
class AutokillService {
  final ProcessService processService;

  AutokillService(this.processService);

  Future<int> killAllExcept(List<AppProcessInfo> apps, Map<String, AppFilterEntry> filter, AutokillMode mode) async {
    var killed = 0;
    for (final app in apps) {
      if (app.isCoreApp) continue;
      final entry = filter[app.packageName];
      if (entry?.mode == AppFilterMode.whitelist) continue;
      if (mode == AutokillMode.blacklist) {
        if (entry?.mode != AppFilterMode.blacklist) continue;
      }
      await processService.stopService(app.packageName);
      killed++;
    }
    return killed;
  }
}
