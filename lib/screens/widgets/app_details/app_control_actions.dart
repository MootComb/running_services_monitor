import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:running_services_monitor/bloc/app_control_bloc/app_control_bloc.dart';
import 'package:running_services_monitor/bloc/settings_bloc/settings_bloc.dart';
import 'package:running_services_monitor/core/app_styles.dart';
import 'package:running_services_monitor/core/dependency_injection/dependency_injection.dart';
import 'package:running_services_monitor/core/extensions.dart';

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
      child: Card(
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
                  _action(context, Icons.pause_circle_outline, context.loc.freezeApp, () => _run(context, AppControlEvent.freeze(packageName))),
                  _action(context, Icons.play_circle_outline, context.loc.unfreezeApp, () => _run(context, AppControlEvent.unfreeze(packageName))),
                  _action(context, Icons.block, context.loc.disableApp, () => _run(context, AppControlEvent.disable(packageName))),
                  _action(context, Icons.check_circle_outline, context.loc.enableApp, () => _run(context, AppControlEvent.enable(packageName))),
                  _action(context, Icons.delete_forever, context.loc.uninstallApp, () => _run(context, AppControlEvent.uninstall(packageName))),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _action(BuildContext context, IconData icon, String label, VoidCallback onTap) {
    return OutlinedButton.icon(
      onPressed: onTap,
      icon: Icon(icon, size: 18),
      label: Text(label, style: AppStyles.captionStyle),
    );
  }

  Future<void> _run(BuildContext context, AppControlEvent event) async {
    final showConf = getIt<SettingsBloc>().state.settings.showConfirmations;
    if (showConf) {
      final ok = await _confirm(context, _labelOf(context, event));
      if (!ok || !context.mounted) return;
    }
    if (context.mounted) {
      context.read<AppControlBloc>().add(event);
    }
  }

  String _labelOf(BuildContext context, AppControlEvent e) {
    return e.maybeWhen(
      freeze: (_) => context.loc.freezeApp,
      unfreeze: (_) => context.loc.unfreezeApp,
      disable: (_) => context.loc.disableApp,
      enable: (_) => context.loc.enableApp,
      uninstall: (_, __) => context.loc.uninstallApp,
      orElse: () => '',
    );
  }

  Future<bool> _confirm(BuildContext context, String title) async {
    final r = await showDialog<bool>(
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
    return r == true;
  }
}
