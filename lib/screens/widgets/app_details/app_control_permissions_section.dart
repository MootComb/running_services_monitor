import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:running_services_monitor/bloc/app_control_bloc/app_control_bloc.dart';
import 'package:running_services_monitor/core/app_styles.dart';
import 'package:running_services_monitor/core/extensions.dart';

class AppControlPermissionsSection extends StatelessWidget {
  final String packageName;

  const AppControlPermissionsSection({super.key, required this.packageName});

  static const permissions = [
    'android.permission.CAMERA',
    'android.permission.RECORD_AUDIO',
    'android.permission.ACCESS_FINE_LOCATION',
    'android.permission.READ_CONTACTS',
    'android.permission.POST_NOTIFICATIONS',
  ];

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: AppStyles.cardMargin,
      child: Padding(
        padding: AppStyles.padding16,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(context.loc.permissions, style: AppStyles.titleStyle),
            AppStyles.spacingH8,
            ...permissions.map((p) => ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(p.split('.').last, style: AppStyles.bodyStyle),
              subtitle: Text(p, style: AppStyles.captionStyle),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.check_circle_outline, color: Colors.green),
                    tooltip: context.loc.grantPermission,
                    onPressed: () => context.read<AppControlBloc>().add(AppControlEvent.grantPermission(packageName, p)),
                  ),
                  IconButton(
                    icon: const Icon(Icons.block, color: Colors.red),
                    tooltip: context.loc.revokePermission,
                    onPressed: () => context.read<AppControlBloc>().add(AppControlEvent.revokePermission(packageName, p)),
                  ),
                ],
              ),
            )),
          ],
        ),
      ),
    );
  }
}
