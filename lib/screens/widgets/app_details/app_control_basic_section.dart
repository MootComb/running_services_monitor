import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:running_services_monitor/bloc/app_control_bloc/app_control_bloc.dart';
import 'package:running_services_monitor/bloc/settings_bloc/settings_bloc.dart';
import 'package:running_services_monitor/core/app_styles.dart';
import 'package:running_services_monitor/core/dependency_injection/dependency_injection.dart';
import 'package:running_services_monitor/core/extensions.dart';

class AppControlBasicSection extends StatelessWidget {
  final String packageName;

  const AppControlBasicSection({super.key, required this.packageName});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: AppStyles.cardMargin,
      child: Padding(
        padding: AppStyles.padding16,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(context.loc.appControl, style: AppStyles.titleStyle),
            AppStyles.spacingH8,
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                OutlinedButton.icon(onPressed: () => confirmAndRun(context, AppControlEvent.freeze(packageName), context.loc.freezeApp), icon: const Icon(Icons.pause_circle_outline, size: 18), label: Text(context.loc.freezeApp, style: AppStyles.captionStyle)),
                OutlinedButton.icon(onPressed: () => confirmAndRun(context, AppControlEvent.unfreeze(packageName), context.loc.unfreezeApp), icon: const Icon(Icons.play_circle_outline, size: 18), label: Text(context.loc.unfreezeApp, style: AppStyles.captionStyle)),
                OutlinedButton.icon(onPressed: () => confirmAndRun(context, AppControlEvent.disable(packageName), context.loc.disableApp), icon: const Icon(Icons.block, size: 18), label: Text(context.loc.disableApp, style: AppStyles.captionStyle)),
                OutlinedButton.icon(onPressed: () => confirmAndRun(context, AppControlEvent.enable(packageName), context.loc.enableApp), icon: const Icon(Icons.check_circle_outline, size: 18), label: Text(context.loc.enableApp, style: AppStyles.captionStyle)),
                OutlinedButton.icon(onPressed: () => confirmAndRun(context, AppControlEvent.uninstall(packageName), context.loc.uninstallApp), icon: const Icon(Icons.delete_forever, size: 18), label: Text(context.loc.uninstallApp, style: AppStyles.captionStyle)),
                OutlinedButton.icon(onPressed: () => confirmAndRun(context, AppControlEvent.uninstall(packageName, keepData: true), context.loc.uninstallKeepData), icon: const Icon(Icons.delete_outline, size: 18), label: Text(context.loc.uninstallKeepData, style: AppStyles.captionStyle)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> confirmAndRun(BuildContext context, AppControlEvent event, String title) async {
    final showConf = getIt<SettingsBloc>().state.settings.showConfirmations;
    if (showConf) {
      final ok = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text(title),
          content: Text(packageName),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(context.loc.cancel)),
            FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(context.loc.ok)),
          ],
        ),
      );
      if (ok != true || !context.mounted) return;
    }
    if (context.mounted) {
      context.read<AppControlBloc>().add(event);
    }
  }
}
