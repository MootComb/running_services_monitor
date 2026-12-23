import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:running_services_monitor/bloc/home_bloc/home_bloc.dart';
import 'package:running_services_monitor/bloc/jobs_bloc/jobs_bloc.dart';
import 'package:running_services_monitor/bloc/network_bloc/network_bloc.dart';
import 'package:running_services_monitor/bloc/persistence_bloc/persistence_bloc.dart';
import 'package:running_services_monitor/bloc/process_tree_bloc/process_tree_bloc.dart';
import 'package:running_services_monitor/bloc/security_status_bloc/security_status_bloc.dart';
import 'package:running_services_monitor/bloc/timeline_bloc/timeline_bloc.dart';
import 'package:running_services_monitor/bloc/wakelock_bloc/wakelock_bloc.dart';
import 'package:running_services_monitor/core/app_styles.dart';
import 'package:running_services_monitor/core/dependency_injection/dependency_injection.dart';
import 'package:running_services_monitor/core/extensions.dart';
import 'package:running_services_monitor/screens/widgets/monitor/process_tree_node.dart';
import 'package:running_services_monitor/screens/widgets/monitor/signature_scan_button.dart';

class MonitorTabSpec {
  final String key;
  final String label;
  final Widget Function() builder;

  const MonitorTabSpec(this.key, this.label, this.builder);
}

List<MonitorTabSpec> buildMonitorTabs(BuildContext context) {
  return [
    MonitorTabSpec('tree', context.loc.processTree, () => const MonitorTreeTab()),
    MonitorTabSpec('wakelocks', context.loc.wakelocks, () => const MonitorWakelockTab()),
    MonitorTabSpec('jobs', context.loc.jobs, () => const MonitorJobsTab()),
    MonitorTabSpec('persistence', context.loc.persistence, () => const MonitorPersistenceTab()),
    MonitorTabSpec('security', context.loc.security, () => const MonitorSecurityTab()),
    MonitorTabSpec('network', context.loc.network, () => const MonitorNetworkTab()),
    MonitorTabSpec('timeline', context.loc.timeline, () => const MonitorTimelineTab()),
  ];
}

class MonitorTabs extends StatelessWidget {
  final TabController tabController;
  final List<MonitorTabSpec> tabs;

  const MonitorTabs({super.key, required this.tabController, required this.tabs});

  @override
  Widget build(BuildContext context) {
    return TabBarView(
      controller: tabController,
      children: tabs.map((t) => t.builder()).toList(),
    );
  }
}

class MonitorTreeTab extends StatelessWidget {
  const MonitorTreeTab({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProcessTreeBloc, ProcessTreeState>(
      builder: (context, state) {
        return state.when(
          initial: () => const Center(child: CircularProgressIndicator()),
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (m) => MonitorErrorRetry(message: m, onRetry: () => context.read<ProcessTreeBloc>().add(const ProcessTreeEvent.load())),
          loaded: (processes, tree) {
            if (processes.isEmpty) return Center(child: Text(context.loc.noEvents));
            final roots = processes.where((p) => p.ppid == 0 || p.ppid == p.pid).toList();
            return ListView(
              padding: AppStyles.padding16,
              children: roots.map((r) => ProcessTreeNode(node: r, tree: tree, depth: 0)).toList(),
            );
          },
        );
      },
    );
  }
}

class MonitorWakelockTab extends StatelessWidget {
  const MonitorWakelockTab({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WakelockBloc, WakelockState>(
      builder: (context, state) => state.when(
        initial: () => const Center(child: CircularProgressIndicator()),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (m) => MonitorErrorRetry(message: m, onRetry: () => context.read<WakelockBloc>().add(const WakelockEvent.load())),
        loaded: (list) => list.isEmpty
            ? Center(child: Text(context.loc.noEvents))
            : ListView.builder(
                padding: AppStyles.padding16,
                itemCount: list.length,
                itemBuilder: (c, i) {
                  final w = list[i];
                  return ListTile(
                    title: Text(w.name, style: AppStyles.bodyStyle),
                    subtitle: Text('${w.type ?? ""} held ${w.heldMs ?? 0} ms${w.ownerUid != null ? " uid=${w.ownerUid}" : ""}'),
                    trailing: Icon(w.isHeld ? Icons.lock : Icons.lock_open, color: w.isHeld ? Colors.orange : Colors.grey),
                  );
                },
              ),
      ),
    );
  }
}

class MonitorJobsTab extends StatelessWidget {
  const MonitorJobsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<JobsBloc, JobsState>(
      builder: (context, state) => state.when(
        initial: () => const Center(child: CircularProgressIndicator()),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (m) => MonitorErrorRetry(message: m, onRetry: () => context.read<JobsBloc>().add(const JobsEvent.load())),
        loaded: (jobs) => jobs.isEmpty
            ? Center(child: Text(context.loc.noEvents))
            : ListView.builder(
                padding: AppStyles.padding16,
                itemCount: jobs.length,
                itemBuilder: (c, i) => ListTile(
                  title: Text('${jobs[i].packageName} #${jobs[i].jobId}', style: AppStyles.bodyStyle),
                  subtitle: Text('${jobs[i].service ?? ""}${jobs[i].isPeriodic ? " periodic ${jobs[i].intervalMs ?? 0}ms" : ""}'),
                  trailing: jobs[i].isRunning ? const Icon(Icons.play_circle, color: Colors.green) : null,
                ),
              ),
      ),
    );
  }
}

class MonitorPersistenceTab extends StatelessWidget {
  const MonitorPersistenceTab({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PersistenceBloc, PersistenceState>(
      builder: (context, state) => state.when(
        initial: () => const Center(child: CircularProgressIndicator()),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (m) => MonitorErrorRetry(message: m, onRetry: () => context.read<PersistenceBloc>().add(const PersistenceEvent.load())),
        loaded: (entries) => entries.isEmpty
            ? Center(child: Text(context.loc.noEvents))
            : Column(
                children: [
                  Padding(
                    padding: AppStyles.padding16,
                    child: Row(
                      children: [
                        Expanded(child: Text(context.loc.persistence, style: AppStyles.titleStyle)),
                        SignatureScanButton(apps: getIt<HomeBloc>().state.value.allApps),
                      ],
                    ),
                  ),
                  Expanded(
                    child: ListView.builder(
                      padding: AppStyles.padding16,
                      itemCount: entries.length,
                      itemBuilder: (c, i) => ListTile(
                        title: Text(entries[i].packageName, style: AppStyles.bodyStyle),
                        subtitle: Text('${entries[i].type.name}: ${entries[i].component ?? ''}'),
                      ),
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}

class MonitorSecurityTab extends StatelessWidget {
  const MonitorSecurityTab({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SecurityStatusBloc, SecurityStatusState>(
      builder: (context, state) => state.when(
        initial: () => const Center(child: CircularProgressIndicator()),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (m) => MonitorErrorRetry(message: m, onRetry: () => context.read<SecurityStatusBloc>().add(const SecurityStatusEvent.load())),
        loaded: (s) => ListView(
          padding: AppStyles.padding16,
          children: [
            ListTile(title: Text(context.loc.selinux), subtitle: Text(s.selinuxMode ?? 'n/a')),
            ListTile(title: Text('Verified Boot'), subtitle: Text(s.verifiedBoot ?? 'n/a')),
            ListTile(title: Text(context.loc.securityPatch), subtitle: Text(s.securityPatch ?? 'n/a')),
            ListTile(title: Text(context.loc.buildFingerprint), subtitle: Text(s.buildFingerprint ?? 'n/a')),
            ListTile(title: Text(context.loc.sdkVersion), subtitle: Text((s.sdkVersion ?? 0).toString())),
            ListTile(title: Text(context.loc.adbEnabled), subtitle: Text((s.adbEnabled ?? false) ? 'yes' : 'no')),
          ],
        ),
      ),
    );
  }
}

class MonitorNetworkTab extends StatelessWidget {
  const MonitorNetworkTab({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NetworkBloc, NetworkState>(
      builder: (context, state) => state.when(
        initial: () => const Center(child: CircularProgressIndicator()),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (m) => MonitorErrorRetry(message: m, onRetry: () => context.read<NetworkBloc>().add(const NetworkEvent.load())),
        loaded: (list) => list.isEmpty
            ? Center(child: Text(context.loc.noEvents))
            : ListView.builder(
                padding: AppStyles.padding16,
                itemCount: list.length,
                itemBuilder: (c, i) {
                  final n = list[i];
                  return ListTile(
                    title: Text('uid=${n.uid} ${n.protocol ?? ""} :${n.localPort}'),
                    subtitle: Text('${n.localAddress}:${n.localPort} -> ${n.remoteAddress}:${n.remotePort} (${n.state ?? ""})'),
                  );
                },
              ),
      ),
    );
  }
}

class MonitorTimelineTab extends StatelessWidget {
  const MonitorTimelineTab({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TimelineBloc, TimelineState>(
      builder: (context, state) => state.when(
        initial: () => const Center(child: CircularProgressIndicator()),
        loaded: (events) => events.isEmpty
            ? Center(child: Text(context.loc.noEvents))
            : ListView.builder(
                padding: AppStyles.padding16,
                itemCount: events.length,
                itemBuilder: (c, i) {
                  final e = events[i];
                  return ListTile(
                    title: Text(e.packageName, style: AppStyles.bodyStyle),
                    subtitle: Text('${e.type.name} ${e.timestamp.toIso8601String()}'),
                  );
                },
              ),
      ),
    );
  }
}

class MonitorErrorRetry extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const MonitorErrorRetry({super.key, required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(message),
          const SizedBox(height: 8),
          FilledButton(onPressed: onRetry, child: const Text('Retry')),
        ],
      ),
    );
  }
}
