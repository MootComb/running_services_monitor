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
          error: (m) => Center(child: Column(mainAxisSize: MainAxisSize.min, children: [Text(m), const SizedBox(height: 8), FilledButton(onPressed: () => context.read<ProcessTreeBloc>().add(const ProcessTreeEvent.load()), child: const Text('Retry'))])),
          loaded: (processes, tree) {
            if (processes.isEmpty) return Center(child: Text(context.loc.noEvents));
            final roots = tree[0] ?? processes.where((p) => p.ppid == 0).toList();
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
                Text('ppid=${widget.node.ppid}', style: AppStyles.captionStyle),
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
        error: (m) => Center(child: Column(mainAxisSize: MainAxisSize.min, children: [Text(m), FilledButton(onPressed: () => context.read<WakelockBloc>().add(const WakelockEvent.load()), child: const Text('Retry'))])),
        loaded: (list) => list.isEmpty
            ? Center(child: Text(context.loc.noEvents))
            : ListView.builder(
                padding: AppStyles.padding16,
                itemCount: list.length,
                itemBuilder: (c, i) {
                  final w = list[i];
                  return ListTile(
                    title: Text(w.name, style: AppStyles.bodyStyle),
                    subtitle: Text(w.isHeld ? 'held ${w.heldMs ?? 0} ms' : 'released'),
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
        error: (m) => Center(child: Column(mainAxisSize: MainAxisSize.min, children: [Text(m), FilledButton(onPressed: () => context.read<JobsBloc>().add(const JobsEvent.load()), child: const Text('Retry'))])),
        loaded: (jobs) => jobs.isEmpty
            ? Center(child: Text(context.loc.noEvents))
            : ListView.builder(
                padding: AppStyles.padding16,
                itemCount: jobs.length,
                itemBuilder: (c, i) => ListTile(
                  title: Text('${jobs[i].packageName} #${jobs[i].jobId}', style: AppStyles.bodyStyle),
                  subtitle: Text(jobs[i].service ?? ''),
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
        error: (m) => Center(child: Column(mainAxisSize: MainAxisSize.min, children: [Text(m), FilledButton(onPressed: () => context.read<PersistenceBloc>().add(const PersistenceEvent.load()), child: const Text('Retry'))])),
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
        error: (m) => Center(child: Column(mainAxisSize: MainAxisSize.min, children: [Text(m), FilledButton(onPressed: () => context.read<SecurityStatusBloc>().add(const SecurityStatusEvent.load()), child: const Text('Retry'))])),
        loaded: (s) => ListView(
          padding: AppStyles.padding16,
          children: [
            ListTile(title: Text(context.loc.selinux), subtitle: Text(s.selinuxMode ?? 'n/a')),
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
        error: (m) => Center(child: Column(mainAxisSize: MainAxisSize.min, children: [Text(m), FilledButton(onPressed: () => context.read<NetworkBloc>().add(const NetworkEvent.load()), child: const Text('Retry'))])),
        loaded: (list) => list.isEmpty
            ? Center(child: Text(context.loc.noEvents))
            : ListView.builder(
                padding: AppStyles.padding16,
                itemCount: list.length,
                itemBuilder: (c, i) {
                  final n = list[i];
                  return ListTile(
                    title: Text('uid=${n.uid} ${n.protocol ?? ''}'),
                    subtitle: Text('${n.localAddress}:${n.localPort} -> ${n.remoteAddress}:${n.remotePort} (${n.state ?? ''})'),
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
