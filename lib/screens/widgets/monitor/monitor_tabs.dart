import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:running_services_monitor/bloc/jobs_bloc/jobs_bloc.dart';
import 'package:running_services_monitor/bloc/network_bloc/network_bloc.dart';
import 'package:running_services_monitor/bloc/persistence_bloc/persistence_bloc.dart';
import 'package:running_services_monitor/bloc/process_tree_bloc/process_tree_bloc.dart';
import 'package:running_services_monitor/bloc/security_status_bloc/security_status_bloc.dart';
import 'package:running_services_monitor/bloc/timeline_bloc/timeline_bloc.dart';
import 'package:running_services_monitor/bloc/wakelock_bloc/wakelock_bloc.dart';
import 'package:running_services_monitor/core/app_styles.dart';
import 'package:running_services_monitor/core/extensions.dart';
import 'package:running_services_monitor/models/linux_process_info.dart';

class MonitorTabs extends StatelessWidget {
  final TabController tabController;
  const MonitorTabs({super.key, required this.tabController});

  @override
  Widget build(BuildContext context) {
    return TabBarView(
      controller: tabController,
      children: [
        _TreeTab(),
        _WakelockTab(),
        _JobsTab(),
        _PersistenceTab(),
        _SecurityTab(),
        _NetworkTab(),
        _TimelineTab(),
      ],
    );
  }
}

class _TreeTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProcessTreeBloc, ProcessTreeState>(
      builder: (context, state) {
        return state.when(
          initial: () => const Center(child: CircularProgressIndicator()),
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (m) => _errorRetry(context, m, () => context.read<ProcessTreeBloc>().add(const ProcessTreeEvent.load())),
          loaded: (processes, tree) {
            if (processes.isEmpty) return Center(child: Text(context.loc.noEvents));
            final roots = processes.where((p) => p.ppid == 0 || p.ppid == p.pid).toList();
            return ListView(
              padding: AppStyles.padding16,
              children: roots.map((r) => _TreeNode(node: r, tree: tree, depth: 0)).toList(),
            );
          },
        );
      },
    );
  }
}

class _TreeNode extends StatefulWidget {
  final LinuxProcessInfo node;
  final Map<int, List<LinuxProcessInfo>> tree;
  final int depth;

  const _TreeNode({required this.node, required this.tree, required this.depth});

  @override
  State<_TreeNode> createState() => _TreeNodeState();
}

class _TreeNodeState extends State<_TreeNode> {
  bool expanded = false;

  @override
  Widget build(BuildContext context) {
    final children = widget.tree[widget.node.pid] ?? const <LinuxProcessInfo>[];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InkWell(
          onTap: children.isNotEmpty ? () => setState(() => expanded = !expanded) : null,
          child: Padding(
            padding: EdgeInsets.only(left: widget.depth * 16.0, top: 4, bottom: 4),
            child: Row(
              children: [
                if (children.isNotEmpty)
                  Icon(expanded ? Icons.expand_less : Icons.expand_more, size: 16)
                else
                  const SizedBox(width: 16),
                Expanded(
                  child: Text('${widget.node.pid} ${widget.node.name}', style: AppStyles.bodyStyle),
                ),
                Text('ppid=${widget.node.ppid}${widget.node.oomScoreAdj != null ? " oom=${widget.node.oomScoreAdj}" : ""}', style: AppStyles.captionStyle),
              ],
            ),
          ),
        ),
        if (expanded) ...children.map((c) => _TreeNode(node: c, tree: widget.tree, depth: widget.depth + 1)),
      ],
    );
  }
}

class _WakelockTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WakelockBloc, WakelockState>(
      builder: (context, state) => state.when(
        initial: () => const Center(child: CircularProgressIndicator()),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (m) => _errorRetry(context, m, () => context.read<WakelockBloc>().add(const WakelockEvent.load())),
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

class _JobsTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<JobsBloc, JobsState>(
      builder: (context, state) => state.when(
        initial: () => const Center(child: CircularProgressIndicator()),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (m) => _errorRetry(context, m, () => context.read<JobsBloc>().add(const JobsEvent.load())),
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

class _PersistenceTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PersistenceBloc, PersistenceState>(
      builder: (context, state) => state.when(
        initial: () => const Center(child: CircularProgressIndicator()),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (m) => _errorRetry(context, m, () => context.read<PersistenceBloc>().add(const PersistenceEvent.load())),
        loaded: (entries) => entries.isEmpty
            ? Center(child: Text(context.loc.noEvents))
            : ListView.builder(
                padding: AppStyles.padding16,
                itemCount: entries.length,
                itemBuilder: (c, i) => ListTile(
                  title: Text(entries[i].packageName, style: AppStyles.bodyStyle),
                  subtitle: Text('${entries[i].type.name}: ${entries[i].component ?? ''}'),
                ),
              ),
      ),
    );
  }
}

class _SecurityTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SecurityStatusBloc, SecurityStatusState>(
      builder: (context, state) => state.when(
        initial: () => const Center(child: CircularProgressIndicator()),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (m) => _errorRetry(context, m, () => context.read<SecurityStatusBloc>().add(const SecurityStatusEvent.load())),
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

class _NetworkTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NetworkBloc, NetworkState>(
      builder: (context, state) => state.when(
        initial: () => const Center(child: CircularProgressIndicator()),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (m) => _errorRetry(context, m, () => context.read<NetworkBloc>().add(const NetworkEvent.load())),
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

class _TimelineTab extends StatelessWidget {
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

Widget _errorRetry(BuildContext context, String message, VoidCallback onRetry) {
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
