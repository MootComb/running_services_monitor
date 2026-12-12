import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:running_services_monitor/core/utils/log_helper.dart';
import 'package:running_services_monitor/models/network_connection_info.dart';
import 'package:running_services_monitor/services/network_service.dart';

part 'network_event.dart';
part 'network_state.dart';
part 'network_bloc.freezed.dart';

@lazySingleton
class NetworkBloc extends Bloc<NetworkEvent, NetworkState> {
  final NetworkService _service;
  NetworkBloc(this._service) : super(const NetworkState.initial()) {
    on<_Load>(_onLoad);
  }

  Future<void> _onLoad(_Load event, Emitter<NetworkState> emit) async {
    emit(const NetworkState.loading());
    try {
      final list = await _service.listConnections();
      emit(NetworkState.loaded(connections: list));
    } catch (e, s) {
      logError(e, s);
      emit(const NetworkState.error(message: 'error'));
    }
  }
}
