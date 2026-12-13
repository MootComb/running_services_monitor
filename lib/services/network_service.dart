import 'package:injectable/injectable.dart';
import 'package:running_services_monitor/core/utils/log_helper.dart';
import 'package:running_services_monitor/models/network_connection_info.dart';
import 'package:running_services_monitor/parsers/network_connection_parser.dart';
import 'package:running_services_monitor/services/shizuku_service.dart';

@lazySingleton
class NetworkService {
  final ShizukuService shizuku;
  NetworkService(this.shizuku);

  Future<List<NetworkConnectionInfo>> listConnections() async {
    final tcp4 = await shizuku.executeCommand('su -c "cat /proc/net/tcp"', logCommand: false) ?? '';
    final tcp6 = await shizuku.executeCommand('su -c "cat /proc/net/tcp6"', logCommand: false) ?? '';
    final udp4 = await shizuku.executeCommand('su -c "cat /proc/net/udp"', logCommand: false) ?? '';
    final combined = [
      ...NetworkConnectionParser.parseProcNetTcp(tcp4, 'tcp'),
      ...NetworkConnectionParser.parseProcNetTcp(tcp6, 'tcp6'),
      ...NetworkConnectionParser.parseProcNetTcp(udp4, 'udp'),
    ];
    logInfo('network: tcp4=${tcp4.length} tcp6=${tcp6.length} udp=${udp4.length} parsed=${combined.length}');
    return combined;
  }
}
