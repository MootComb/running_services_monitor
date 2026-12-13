import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:running_services_monitor/bloc/app_control_bloc/app_control_bloc.dart';
import 'package:running_services_monitor/core/app_styles.dart';
import 'package:running_services_monitor/core/dependency_injection/dependency_injection.dart';
import 'package:running_services_monitor/core/extensions.dart';
import 'package:running_services_monitor/services/app_permissions_service.dart';

class AppControlPermissionsSection extends StatefulWidget {
  final String packageName;

  const AppControlPermissionsSection({super.key, required this.packageName});

  @override
  State<AppControlPermissionsSection> createState() => AppControlPermissionsSectionState();
}

class AppControlPermissionsSectionState extends State<AppControlPermissionsSection> {
  List<AppPermission> permissions = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    final list = await getIt<AppPermissionsService>().list(widget.packageName);
    if (mounted) {
      setState(() {
        permissions = list;
        loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AppControlBloc, AppControlState>(
      listener: (context, state) {
        state.mapOrNull(
          success: (_) => load(),
        );
      },
      child: Card(
        margin: AppStyles.cardMargin,
        child: Padding(
          padding: AppStyles.padding16,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(context.loc.permissions, style: AppStyles.titleStyle),
              AppStyles.spacingH8,
              if (loading)
                const Center(child: CircularProgressIndicator())
              else if (permissions.isEmpty)
                Text(context.loc.noEvents)
              else
                ...permissions.map((p) => SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(p.name.split('.').last, style: AppStyles.bodyStyle),
                  subtitle: Text('${p.name} · ${p.granted ? context.loc.granted : context.loc.denied}', style: AppStyles.captionStyle),
                  value: p.granted,
                  onChanged: (v) {
                    context.read<AppControlBloc>().add(
                      v ? AppControlEvent.grantPermission(widget.packageName, p.name) : AppControlEvent.revokePermission(widget.packageName, p.name),
                    );
                  },
                )),
            ],
          ),
        ),
      ),
    );
  }
}
