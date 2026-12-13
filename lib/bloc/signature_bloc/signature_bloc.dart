import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:running_services_monitor/core/utils/log_helper.dart';
import 'package:running_services_monitor/models/app_signature_entry.dart';
import 'package:running_services_monitor/services/persistence_service.dart';

part 'signature_event.dart';
part 'signature_state.dart';
part 'signature_bloc.freezed.dart';
part 'signature_bloc.g.dart';

@lazySingleton
class SignatureBloc extends HydratedBloc<SignatureEvent, SignatureState> {
  final PersistenceService service;
  SignatureBloc(this.service) : super(const SignatureState()) {
    on<_Scan>(onScan);
    on<_Clear>(onClear);
  }

  Future<void> onScan(_Scan event, Emitter<SignatureState> emit) async {
    try {
      final parsed = await service.scanSignatures(event.packages);
      final next = Map<String, AppSignatureEntry>.from(state.entries);
      final changed = <String>[];
      final now = DateTime.now();
      for (final p in parsed) {
        if (p.signature == null) continue;
        final prev = next[p.packageName];
        if (prev == null) {
          next[p.packageName] = AppSignatureEntry(packageName: p.packageName, signature: p.signature!, firstSeen: now);
        } else if (prev.signature != p.signature) {
          next[p.packageName] = prev.copyWith(signature: p.signature!, lastChanged: now);
          changed.add(p.packageName);
        }
      }
      emit(state.copyWith(entries: next, changed: changed));
    } catch (e, s) {
      logError(e, s);
    }
  }

  Future<void> onClear(_Clear event, Emitter<SignatureState> emit) async {
    emit(const SignatureState());
  }

  @override
  SignatureState? fromJson(Map<String, dynamic> json) {
    try {
      return SignatureState.fromJson(json);
    } catch (e, s) {
      logError(e, s);
      return null;
    }
  }

  @override
  Map<String, dynamic>? toJson(SignatureState state) => state.toJson();
}
