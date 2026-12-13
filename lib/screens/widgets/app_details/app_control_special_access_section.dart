import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:running_services_monitor/bloc/app_control_bloc/app_control_bloc.dart';
import 'package:running_services_monitor/core/app_styles.dart';
import 'package:running_services_monitor/core/extensions.dart';

class AppControlSpecialAccessSection extends StatelessWidget {
  final String packageName;

  const AppControlSpecialAccessSection({super.key, required this.packageName});

  static const ops = [
    'SYSTEM_ALERT_WINDOW',
    'RUN_IN_BACKGROUND',
    'BOOT_COMPLETED',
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
            Text(context.loc.specialAccess, style: AppStyles.titleStyle),
            AppStyles.spacingH8,
            ...ops.map((op) => ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(op, style: AppStyles.bodyStyle),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextButton(onPressed: () => context.read<AppControlBloc>().add(AppControlEvent.setAppOp(packageName, op, 'allow')), child: Text(context.loc.allow)),
                  TextButton(onPressed: () => context.read<AppControlBloc>().add(AppControlEvent.setAppOp(packageName, op, 'ignore')), child: Text(context.loc.ignore)),
                  TextButton(onPressed: () => context.read<AppControlBloc>().add(AppControlEvent.setAppOp(packageName, op, 'deny')), child: Text(context.loc.deny)),
                ],
              ),
            )),
          ],
        ),
      ),
    );
  }
}
