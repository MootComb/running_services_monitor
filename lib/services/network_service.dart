import 'package:injectable/injectable.dart';
import 'package:running_services_monitor/models/network_connection_info.dart';
import 'package:running_services_monitor/parsers/network_connection_parser.dart';
import 'package:running_services_monitor/services/shizuku_service.dart';

@lazySingleton
class NetworkService {
  final ShizukuService _shizuku;
  NetworkService(this._shizuku);

  Future<List<NetworkConnectionInfo>> listConnections() async {
    final tcp4 = await _shizuku.executeCommand('cat /proc/net/tcp', logCommand: false) ?? '';
    final tcp6 = await _shizuku.executeCommand('cat /proc/net/tcp6', logCommand: false) ?? '';
    final udp4 = await _shizuku.executeCommand('cat /proc/net/udp', logCommand: false) ?? '';
    return [
      ...NetworkConnectionParser.parseProcNetTcp(tcp4, 'tcp'),
      ...NetworkConnectionParser.parseProcNetTcp(tcp6, 'tcp6'),
      ...NetworkConnectionParser.parseProcNetTcp(udp4, 'udp'),
    ];
  }
}
