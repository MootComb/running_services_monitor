import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:running_services_monitor/core/utils/log_helper.dart';
import 'package:running_services_monitor/models/linux_process_info.dart';
import 'package:running_services_monitor/parsers/linux_process_parser.dart';
import 'package:running_services_monitor/services/linux_process_service.dart';
import 'package:running_services_monitor/services/timeline_service.dart';

part 'process_tree_event.dart';
part 'process_tree_state.dart';
part 'process_tree_bloc.freezed.dart';

@lazySingleton
class ProcessTreeBloc extends Bloc<ProcessTreeEvent, ProcessTreeState> {
  final LinuxProcessService service;
  final TimelineService timeline;
  List<LinuxProcessInfo> previous = [];
  Map<String, List<DateTime>> restartHistory = {};

  ProcessTreeBloc(this.service, this.timeline) : super(const ProcessTreeState.initial()) {
    on<_Load>(onLoad);
  }

  Future<void> onLoad(_Load event, Emitter<ProcessTreeState> emit) async {
    emit(const ProcessTreeState.loading());
    try {
      final procs = await service.listProcesses();
      final pids = {for (final p in procs) p.pid};
      final prevPids = {for (final p in previous) p.pid};
      final now = DateTime.now();
      for (final p in procs) {
        if (!prevPids.contains(p.pid) && p.ppid != 0 && p.ppid != p.pid) {
          timeline.addProcessStart(packageName: p.name, pid: p.pid, uid: p.uid);
          restartHistory.putIfAbsent(p.name, () => []).add(now);
          if (restartHistory[p.name]!.length > 10) restartHistory[p.name]!.removeAt(0);
        }
      }
      for (final p in previous) {
        if (!pids.contains(p.pid)) {
          timeline.addProcessStop(packageName: p.name, pid: p.pid);
        }
      }
      final enriched = procs.map((p) {
        final reason = detectSuspiciousReason(p, procs);
        return p.copyWith(
          isSuspicious: reason != null,
          suspiciousReason: reason,
          restartHistory: restartHistory[p.name] ?? const [],
        );
      }).toList();
      previous = enriched;
      final tree = LinuxProcessParser.buildTree(enriched);
      emit(ProcessTreeState.loaded(enriched, tree));
    } catch (e, s) {
      logError(e, s);
      emit(ProcessTreeState.error(e.toString()));
    }
  }

  String? detectSuspiciousReason(LinuxProcessInfo p, List<LinuxProcessInfo> all) {
    const dangerous = ['sh', 'su', 'debuggerd', 'adbd', 'busybox'];
    if (dangerous.contains(p.name)) return 'dangerous_name';
    if (p.ppid == 0 || p.ppid == p.pid) return null;
    if (!all.any((o) => o.pid == p.ppid)) return 'orphan_ppid';
    return null;
  }
}
