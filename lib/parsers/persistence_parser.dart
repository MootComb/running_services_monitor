import 'package:running_services_monitor/models/persistence_entry.dart';

class PersistenceParser {
  static final _actionLineIndented = RegExp(r'^\s{0,8}([a-zA-Z0-9_.]+\.(?:BOOT_COMPLETED|LOCKED_BOOT_COMPLETED|PRE_BOOT_COMPLETED)):\s*$');
  static final _receiverLine = RegExp(r'^\s+[0-9a-f]+\s+([\w.]+)/([\w.$]+)');
  static final _componentInfo = RegExp(r'ComponentInfo\{([\w.]+)/([\w.$]+)\}');
  static final _vpnPkg = RegExp(r'VPN.*?pkg[=:]\s*([\w.]+)');
  static final _tunLine = RegExp(r'^\s*\d+:\s+(tun\d+|ppp\d+):.*?uid=(\d+)');

  static List<PersistenceEntry> parseBootReceivers(String output) {
    final result = <PersistenceEntry>[];
    var inBoot = false;
    for (final raw in output.split('\n')) {
      final line = raw.trimRight();
      final actionM = _actionLineIndented.firstMatch(line);
      if (actionM != null) {
        final action = actionM.group(1) ?? '';
        inBoot = action.endsWith('.BOOT_COMPLETED') || action.endsWith('.LOCKED_BOOT_COMPLETED') || action.endsWith('.PRE_BOOT_COMPLETED');
        continue;
      }
      if (!inBoot) continue;
      if (line.trim().isEmpty || !line.startsWith(' ')) {
        inBoot = false;
        continue;
      }
      final m = _receiverLine.firstMatch(line);
      if (m != null) {
        result.add(PersistenceEntry(
          packageName: m.group(1) ?? '',
          type: PersistenceType.bootReceiver,
          component: m.group(2),
        ));
        continue;
      }
      if (line.startsWith('      ')) inBoot = false;
    }
    return result;
  }

  static List<PersistenceEntry> parseAccessibility(String output) {
    if (output.trim() == 'null' || output.trim().isEmpty) return [];
    return output
        .split(':')
        .where((s) => s.trim().isNotEmpty)
        .map((s) => s.split('/').first)
        .map((pkg) => PersistenceEntry(packageName: pkg, type: PersistenceType.accessibility))
        .toList();
  }

  static List<PersistenceEntry> parseDeviceAdmins(String output) {
    final result = <PersistenceEntry>[];
    final seen = <String>{};
    for (final m in _componentInfo.allMatches(output)) {
      final pkg = m.group(1) ?? '';
      if (seen.add(pkg)) {
        result.add(PersistenceEntry(packageName: pkg, type: PersistenceType.deviceAdmin, component: m.group(2)));
      }
    }
    return result;
  }

  static List<PersistenceEntry> parseVpn(String output) {
    final result = <PersistenceEntry>[];
    final seen = <String>{};
    for (final raw in output.split('\n')) {
      final m1 = _vpnPkg.firstMatch(raw);
      if (m1 != null) {
        final pkg = m1.group(1)!;
        if (seen.add(pkg)) {
          result.add(PersistenceEntry(packageName: pkg, type: PersistenceType.vpn, detail: 'vpn_service'));
        }
        continue;
      }
      final m2 = _tunLine.firstMatch(raw);
      if (m2 != null) {
        final iface = m2.group(1)!;
        final uid = m2.group(2)!;
        if (seen.add('iface:$iface')) {
          result.add(PersistenceEntry(packageName: 'uid=$uid', type: PersistenceType.vpn, detail: iface));
        }
      }
    }
    return result;
  }

  static List<PersistenceEntry> parseNotificationListeners(String output) {
    final result = <PersistenceEntry>[];
    final seen = <String>{};
    var inAllowed = false;
    for (final raw in output.split('\n')) {
      final line = raw.trimRight();
      if (line.contains('Allowed notification listeners:')) {
        inAllowed = true;
        continue;
      }
      if (line.contains('All notification listeners') || line.contains('Live notification listeners')) {
        inAllowed = false;
        continue;
      }
      if (!inAllowed) continue;
      for (final m in _componentInfo.allMatches(line)) {
        final pkg = m.group(1) ?? '';
        if (pkg.contains('systemui') || pkg.contains('ext.services')) continue;
        if (seen.add(pkg)) {
          result.add(PersistenceEntry(packageName: pkg, type: PersistenceType.notificationListener, component: m.group(2)));
        }
      }
    }
    return result;
  }

  static List<PersistenceEntry> parseOverlay(String output) {
    return output
        .split('\n')
        .where((l) => l.trim().isNotEmpty && !l.contains(':'))
        .map((pkg) => PersistenceEntry(packageName: pkg.trim(), type: PersistenceType.overlay))
        .toList();
  }

  static List<PersistenceEntry> parseSignatures(String output) {
    final result = <PersistenceEntry>[];
    final sigM = RegExp(r'signatures=\[([0-9a-fA-F]+)\]').firstMatch(output);
    final pkgM = RegExp(r'Package \[([\w.]+)\]').firstMatch(output);
    if (sigM != null && pkgM != null) {
      result.add(PersistenceEntry(
        packageName: pkgM.group(1) ?? '',
        type: PersistenceType.signature,
        signature: sigM.group(1),
      ));
    }
    return result;
  }
}
