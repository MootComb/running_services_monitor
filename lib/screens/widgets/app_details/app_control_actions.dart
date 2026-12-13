import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:running_services_monitor/bloc/app_control_bloc/app_control_bloc.dart';
import 'package:running_services_monitor/core/extensions.dart';
import 'app_control_basic_section.dart';
import 'app_control_permissions_section.dart';
import 'app_control_special_access_section.dart';

class AppControlActions extends StatelessWidget {
  final String packageName;

  const AppControlActions({super.key, required this.packageName});

  @override
  Widget build(BuildContext context) {
    return BlocListener<AppControlBloc, AppControlState>(
      listener: (context, state) {
        state.mapOrNull(
          success: (s) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('${s.action}: ${s.packageName}'))),
          error: (s) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(s.message))),
        );
      },
      child: Column(
        children: [
          AppControlBasicSection(packageName: packageName),
          AppControlPermissionsSection(packageName: packageName),
          AppControlSpecialAccessSection(packageName: packageName),
        ],
      ),
    );
  }
}
