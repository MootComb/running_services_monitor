import 'package:injectable/injectable.dart';
import 'package:running_services_monitor/core/utils/log_helper.dart';
import 'package:running_services_monitor/models/persistence_entry.dart';
import 'package:running_services_monitor/parsers/persistence_parser.dart';
import 'package:running_services_monitor/services/shizuku_service.dart';

@lazySingleton
class PersistenceService {
  final ShizukuService shizuku;
  PersistenceService(this.shizuku);

  Future<List<PersistenceEntry>> listPersistence() async {
    final result = <PersistenceEntry>[];
    final boot = await shizuku.executeCommand('dumpsys package receivers 2>/dev/null | grep -A80 BOOT_COMPLETED', logCommand: false) ?? '';
    result.addAll(PersistenceParser.parseBootReceivers(boot));
    final acc = await shizuku.executeCommand('settings get secure enabled_accessibility_services', logCommand: false) ?? '';
    result.addAll(PersistenceParser.parseAccessibility(acc));
    final admin = await shizuku.executeCommand('dumpsys device_policy | grep admin=', logCommand: false) ?? '';
    result.addAll(PersistenceParser.parseDeviceAdmins(admin));
    final notif = await shizuku.executeCommand('dumpsys notification 2>/dev/null | grep -A20 "Allowed notification listeners"', logCommand: false) ?? '';
    result.addAll(PersistenceParser.parseNotificationListeners(notif));
    final overlay = await shizuku.executeCommand('appops query-op SYSTEM_ALERT_WINDOW allow', logCommand: false) ?? '';
    result.addAll(PersistenceParser.parseOverlay(overlay));
    final vpn = await shizuku.executeCommand('dumpsys connectivity --diag 2>/dev/null | grep -iE "vpn|tun[0-9]" | head -30', logCommand: false) ?? '';
    result.addAll(PersistenceParser.parseVpn(vpn));
    logInfo('persistence: total=${result.length}');
    return result;
  }

  Future<List<PersistenceEntry>> scanSignatures(List<String> packages) async {
    final result = <PersistenceEntry>[];
    for (final pkg in packages) {
      final out = await shizuku.executeCommand('dumpsys package $pkg 2>/dev/null | grep -E "signatures=" | head -1', logCommand: false) ?? '';
      if (out.trim().isEmpty) continue;
      final parsed = PersistenceParser.parseSignatures('Package [$pkg]\n$out');
      result.addAll(parsed);
    }
    return result;
  }
}
