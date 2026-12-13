import 'package:injectable/injectable.dart';
import 'package:running_services_monitor/core/utils/log_helper.dart';
import 'package:running_services_monitor/models/persistence_entry.dart';
import 'package:running_services_monitor/parsers/persistence_parser.dart';
import 'package:running_services_monitor/services/shizuku_service.dart';

@lazySingleton
class PersistenceService {
  final ShizukuService _shizuku;
  PersistenceService(this._shizuku);

  Future<List<PersistenceEntry>> listPersistence() async {
    final result = <PersistenceEntry>[];
    final boot = await _shizuku.executeCommand('dumpsys package receivers 2>/dev/null | grep -B1 BOOT_COMPLETED', logCommand: false) ?? '';
    result.addAll(PersistenceParser.parseBootReceivers(boot));
    final acc = await _shizuku.executeCommand('/system/bin/settings get secure enabled_accessibility_services', logCommand: false) ?? '';
    result.addAll(PersistenceParser.parseAccessibility(acc));
    final admin = await _shizuku.executeCommand('dumpsys device_policy | grep -E "admin="', logCommand: false) ?? '';
    result.addAll(PersistenceParser.parseDeviceAdmins(admin));
    final vpn = await _shizuku.executeCommand('dumpsys connectivity | grep -E "VPN"', logCommand: false) ?? '';
    result.addAll(PersistenceParser.parseVpn(vpn));
    final notif = await _shizuku.executeCommand('dumpsys notification --noredact | grep -E "listeners"', logCommand: false) ?? '';
    result.addAll(PersistenceParser.parseNotificationListeners(notif));
    logInfo('persistence: total=${result.length}');
    return result;
  }
}
