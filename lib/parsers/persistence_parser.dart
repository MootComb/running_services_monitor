import 'package:running_services_monitor/models/persistence_entry.dart';

class PersistenceParser {
  static final _pkgLine = RegExp(r'^Package \[([\w.]+)\]');
  static final _recvLine = RegExp(r'^\s*([\w.]+)/([\w.$]+)');
  static final _sigLine = RegExp(r'signatures=\[([0-9a-fA-F]+)\]');

  static List<PersistenceEntry> parseBootReceivers(String output) {
    final result = <PersistenceEntry>[];
    String? pkg;
    for (final raw in output.split('\n')) {
      final line = raw.trimRight();
      final pkgM = _pkgLine.firstMatch(line);
      if (pkgM != null) {
        pkg = pkgM.group(1);
        continue;
      }
      if (pkg == null) continue;
      final m = _recvLine.firstMatch(line);
      if (m != null) {
        result.add(PersistenceEntry(packageName: pkg, type: PersistenceType.bootReceiver, component: m.group(2)));
      }
    }
    return result;
  }

  static List<PersistenceEntry> parseAccessibility(String output) {
    return output
        .split(':')
        .where((s) => s.trim().isNotEmpty)
        .map((s) => s.split('/').first)
        .map((pkg) => PersistenceEntry(packageName: pkg, type: PersistenceType.accessibility))
        .toList();
  }

  static List<PersistenceEntry> parseDeviceAdmins(String output) {
    final re = RegExp(r'([\w.]+)/([\w.$]+)');
    final seen = <String>{};
    final result = <PersistenceEntry>[];
    for (final m in re.allMatches(output)) {
      final pkg = m.group(1) ?? '';
      if (seen.add(pkg)) {
        result.add(PersistenceEntry(packageName: pkg, type: PersistenceType.deviceAdmin, component: m.group(2)));
      }
    }
    return result;
  }

  static List<PersistenceEntry> parseVpn(String output) {
    final re = RegExp(r'VPN.*?package=?([\w.]+)');
    final seen = <String>{};
    final result = <PersistenceEntry>[];
    for (final m in re.allMatches(output)) {
      final pkg = m.group(1) ?? '';
      if (seen.add(pkg)) {
        result.add(PersistenceEntry(packageName: pkg, type: PersistenceType.vpn));
      }
    }
    return result;
  }

  static List<PersistenceEntry> parseNotificationListeners(String output) {
    final re = RegExp(r'([\w.]+)/([\w.$]+)');
    final seen = <String>{};
    final result = <PersistenceEntry>[];
    for (final m in re.allMatches(output)) {
      final pkg = m.group(1) ?? '';
      if (seen.add(pkg)) {
        result.add(PersistenceEntry(packageName: pkg, type: PersistenceType.notificationListener, component: m.group(2)));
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
    final sigM = _sigLine.firstMatch(output);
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
