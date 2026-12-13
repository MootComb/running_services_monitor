import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:running_services_monitor/bloc/app_control_bloc/app_control_bloc.dart';
import 'package:running_services_monitor/core/app_styles.dart';
import 'package:running_services_monitor/core/dependency_injection/dependency_injection.dart';
import 'package:running_services_monitor/core/extensions.dart';
import 'package:running_services_monitor/services/app_ops_service.dart';

class AppControlSpecialAccessSection extends StatefulWidget {
  final String packageName;

  const AppControlSpecialAccessSection({super.key, required this.packageName});

  @override
  State<AppControlSpecialAccessSection> createState() => AppControlSpecialAccessSectionState();
}

class AppControlSpecialAccessSectionState extends State<AppControlSpecialAccessSection> {
  Map<String, String> modes = {};
  bool loading = true;

  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    final list = await getIt<AppOpsService>().list(widget.packageName);
    if (mounted) {
      setState(() {
        modes = list;
        loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AppControlBloc, AppControlState>(
      listener: (context, state) {
        state.mapOrNull(success: (_) => load());
      },
      child: Card(
        margin: AppStyles.cardMargin,
        child: Padding(
          padding: AppStyles.padding16,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(context.loc.specialAccess, style: AppStyles.titleStyle),
              AppStyles.spacingH8,
              if (loading)
                const Center(child: CircularProgressIndicator())
              else
                ...modes.entries.map((e) => ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(e.key, style: AppStyles.bodyStyle),
                  subtitle: SegmentedButton<String>(
                    segments: [
                      ButtonSegment(value: 'allow', label: Text(context.loc.allow)),
                      ButtonSegment(value: 'default', label: Text(context.loc.ignore)),
                      ButtonSegment(value: 'deny', label: Text(context.loc.deny)),
                    ],
                    selected: {e.value == 'default' ? 'default' : e.value},
                    onSelectionChanged: (s) {
                      context.read<AppControlBloc>().add(AppControlEvent.setAppOp(widget.packageName, e.key, s.first));
                    },
                  ),
                )),
            ],
          ),
        ),
      ),
    );
  }
}
