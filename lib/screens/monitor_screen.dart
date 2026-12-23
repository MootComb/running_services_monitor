import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:running_services_monitor/bloc/jobs_bloc/jobs_bloc.dart';
import 'package:running_services_monitor/bloc/network_bloc/network_bloc.dart';
import 'package:running_services_monitor/bloc/persistence_bloc/persistence_bloc.dart';
import 'package:running_services_monitor/bloc/process_tree_bloc/process_tree_bloc.dart';
import 'package:running_services_monitor/bloc/security_status_bloc/security_status_bloc.dart';
import 'package:running_services_monitor/bloc/settings_bloc/settings_bloc.dart';
import 'package:running_services_monitor/bloc/timeline_bloc/timeline_bloc.dart';
import 'package:running_services_monitor/bloc/wakelock_bloc/wakelock_bloc.dart';
import 'package:running_services_monitor/core/app_styles.dart';
import 'package:running_services_monitor/core/dependency_injection/dependency_injection.dart';
import 'package:running_services_monitor/core/extensions.dart';
import 'package:running_services_monitor/core/utils/log_helper.dart';
import 'package:running_services_monitor/screens/widgets/monitor/monitor_tabs.dart';

class MonitorScreen extends StatefulWidget {
  const MonitorScreen({super.key});

  @override
  State<MonitorScreen> createState() => _MonitorScreenState();
}

class _MonitorScreenState extends State<MonitorScreen> with TickerProviderStateMixin {
  TabController? _tabController;
  late final SettingsBloc _settingsBloc;
  List<MonitorTabSpec> _tabs = const [];

  @override
  void initState() {
    super.initState();
    _settingsBloc = getIt<SettingsBloc>();
    _settingsBloc.stream.listen((_) => _rebuildTabs());
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _rebuildTabs();
      _reloadAll();
    });
  }

  void _rebuildTabs() {
    final s = _settingsBloc.state.settings;
    final visible = <String>{
      if (s.showProcessTree) 'tree',
      if (s.showWakelocks) 'wakelocks',
      if (s.showJobs) 'jobs',
      if (s.showPersistence) 'persistence',
      if (s.showSecurity) 'security',
      if (s.showNetwork) 'network',
      if (s.showTimeline) 'timeline',
    };
    final all = buildMonitorTabs(context).where((t) => visible.contains(t.key)).toList();
    if (!mounted) return;
    setState(() {
      _tabs = all;
      _tabController?.dispose();
      _tabController = TabController(length: all.length, vsync: this);
    });
  }

  void _reloadAll() {
    logInfo('monitor: reloadAll');
    getIt<ProcessTreeBloc>().add(const ProcessTreeEvent.load());
    getIt<WakelockBloc>().add(const WakelockEvent.load());
    getIt<JobsBloc>().add(const JobsEvent.load());
    getIt<PersistenceBloc>().add(const PersistenceEvent.load());
    getIt<SecurityStatusBloc>().add(const SecurityStatusEvent.load());
    getIt<NetworkBloc>().add(const NetworkEvent.load());
    getIt<TimelineBloc>().add(const TimelineBlocEvent.load());
  }

  @override
  void dispose() {
    _tabController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tabs = _tabs;
    if (tabs.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: Text(context.loc.monitor, style: AppStyles.headlineStyle)),
        body: Center(child: Text(context.loc.noEvents)),
      );
    }
    return Scaffold(
      appBar: AppBar(
        title: Text(context.loc.monitor, style: AppStyles.headlineStyle),
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          tabs: tabs.map((t) => Tab(text: t.label)).toList(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _reloadAll,
            tooltip: context.loc.refresh,
          ),
        ],
      ),
      body: MultiBlocProvider(
        providers: [
          BlocProvider.value(value: getIt<ProcessTreeBloc>()),
          BlocProvider.value(value: getIt<WakelockBloc>()),
          BlocProvider.value(value: getIt<JobsBloc>()),
          BlocProvider.value(value: getIt<PersistenceBloc>()),
          BlocProvider.value(value: getIt<SecurityStatusBloc>()),
          BlocProvider.value(value: getIt<NetworkBloc>()),
          BlocProvider.value(value: getIt<TimelineBloc>()),
        ],
        child: MonitorTabs(tabController: _tabController!, tabs: tabs),
      ),
    );
  }
}
