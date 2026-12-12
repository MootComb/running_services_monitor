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
import 'package:running_services_monitor/core/dependency_injection/dependency_injection.dart';
import 'package:running_services_monitor/core/extensions.dart';
import 'package:running_services_monitor/screens/widgets/monitor/monitor_tabs.dart';

class MonitorScreen extends StatelessWidget {
  const MonitorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => getIt<ProcessTreeBloc>()..add(const ProcessTreeEvent.load())),
        BlocProvider(create: (_) => getIt<WakelockBloc>()..add(const WakelockEvent.load())),
        BlocProvider(create: (_) => getIt<JobsBloc>()..add(const JobsEvent.load())),
        BlocProvider(create: (_) => getIt<PersistenceBloc>()..add(const PersistenceEvent.load())),
        BlocProvider(create: (_) => getIt<SecurityStatusBloc>()..add(const SecurityStatusEvent.load())),
        BlocProvider(create: (_) => getIt<NetworkBloc>()..add(const NetworkEvent.load())),
        BlocProvider(create: (_) => getIt<TimelineBloc>()..add(const TimelineBlocEvent.load())),
      ],
      child: DefaultTabController(
        length: 7,
        child: Scaffold(
          appBar: AppBar(
            title: Text(context.loc.monitor, style: AppStyles.headlineStyle),
            bottom: const TabBar(
              isScrollable: true,
              tabs: [
                Tab(text: 'Tree'),
                Tab(text: 'Wakelocks'),
                Tab(text: 'Jobs'),
                Tab(text: 'Persistence'),
                Tab(text: 'Security'),
                Tab(text: 'Network'),
                Tab(text: 'Timeline'),
              ],
            ),
          ),
          body: const MonitorTabs(),
        ),
      ),
    );
  }
}
