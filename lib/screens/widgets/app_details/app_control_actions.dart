import 'package:flutter/material.dart';
import 'app_control_basic_section.dart';
import 'app_control_permissions_section.dart';
import 'app_control_special_access_section.dart';

class AppControlActions extends StatelessWidget {
  final String packageName;

  const AppControlActions({super.key, required this.packageName});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AppControlBasicSection(packageName: packageName),
        AppControlPermissionsSection(packageName: packageName),
        AppControlSpecialAccessSection(packageName: packageName),
      ],
    );
  }
}
