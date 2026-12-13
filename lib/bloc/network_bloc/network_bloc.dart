import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:running_services_monitor/services/timeline_service.dart';
import 'package:running_services_monitor/core/utils/log_helper.dart';
import 'package:running_services_monitor/models/network_connection_info.dart';
import 'package:running_services_monitor/services/network_service.dart';

part 'network_event.dart';
part 'network_state.dart';
part 'network_bloc.freezed.dart';

@lazySingleton
class NetworkBloc extends Bloc<NetworkEvent, NetworkState> {
  final NetworkService _service;
  final TimelineService _timeline;
  NetworkBloc(this._service, this._timeline) : super(const NetworkState.initial()) {
    on<_Load>(_onLoad);
  }

  Future<void> _onLoad(_Load event, Emitter<NetworkState> emit) async {
    emit(const NetworkState.loading());
    try {
      final list = await _service.listConnections();
      for (final c in list) { _timeline.addNetwork(packageName: c.packageName ?? 'uid${c.uid}', detail: '${c.localPort}->${c.remotePort}'); }
      emit(NetworkState.loaded(connections: list));
    } catch (e, s) {
      logError(e, s);
      emit(const NetworkState.error(message: 'error'));
    }
  }
}
