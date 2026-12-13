import 'package:freezed_annotation/freezed_annotation.dart';

part 'network_connection_info.freezed.dart';
part 'network_connection_info.g.dart';

@freezed
abstract class NetworkConnectionInfo with _$NetworkConnectionInfo {
  const factory NetworkConnectionInfo({
    required int uid,
    String? packageName,
    String? protocol,
    String? localAddress,
    int? localPort,
    String? remoteAddress,
    int? remotePort,
    String? state,
    int? inode,
    int? txBytes,
    int? rxBytes,
  }) = _NetworkConnectionInfo;

  factory NetworkConnectionInfo.fromJson(Map<String, dynamic> json) => _$NetworkConnectionInfoFromJson(json);
}
