import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:running_services_monitor/bloc/settings_bloc/settings_bloc.dart';
import 'package:running_services_monitor/core/app_styles.dart';
import 'package:running_services_monitor/core/dependency_injection/dependency_injection.dart';
import 'package:running_services_monitor/core/extensions.dart';
import 'package:running_services_monitor/models/app_settings.dart';

class PeriodicAutokillSection extends StatelessWidget {
  const PeriodicAutokillSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocSelector<SettingsBloc, SettingsState, ({bool enabled, Duration interval, AutokillMode mode})>(
      bloc: getIt<SettingsBloc>(),
      selector: (state) => (
        enabled: state.settings.periodicAutokillEnabled,
        interval: state.settings.periodicAutokillInterval,
        mode: state.settings.autokillMode,
      ),
      builder: (context, data) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Autokill', style: AppStyles.titleStyle.copyWith(fontWeight: FontWeight.bold)),
            AppStyles.spacingH8,
            SegmentedButton<AutokillMode>(
              segments: [
                ButtonSegment(value: AutokillMode.blacklist, label: Text(context.loc.blacklist)),
                ButtonSegment(value: AutokillMode.allExceptWhitelist, label: Text(context.loc.allExceptWhitelist)),
              ],
              selected: {data.mode},
              onSelectionChanged: (s) => getIt<SettingsBloc>().add(SettingsEvent.setAutokillMode(s.first)),
            ),
            AppStyles.spacingH16,
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Periodic autokill'),
              value: data.enabled,
              onChanged: (v) => getIt<SettingsBloc>().add(SettingsEvent.setPeriodicAutokillEnabled(v)),
            ),
            if (data.enabled)
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Interval (minutes)'),
                subtitle: Text(_formatInterval(data.interval)),
                trailing: const Icon(Icons.edit),
                onTap: () => _editInterval(context, data.interval),
              ),
          ],
        );
      },
    );
  }

  String _formatInterval(Duration d) {
    final minutes = d.inMilliseconds / 60000.0;
    if (minutes == minutes.roundToDouble()) return '${minutes.toInt()} min';
    return '${minutes.toStringAsFixed(4)} min';
  }

  Future<void> _editInterval(BuildContext context, Duration current) async {
    final ctrl = TextEditingController(text: (current.inMilliseconds / 60000.0).toString());
    final result = await showDialog<Duration?>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Interval (minutes)'),
        content: TextField(
          controller: ctrl,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: const InputDecoration(labelText: 'Interval (minutes)'),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          FilledButton(
            onPressed: () {
              final v = double.tryParse(ctrl.text.replaceAll(',', '.')) ?? 0;
              final ms = (v * 60000).round();
              Navigator.pop(ctx, Duration(milliseconds: ms > 0 ? ms : 60000));
            },
            child: const Text('OK'),
          ),
        ],
      ),
    );
    if (result != null) {
      getIt<SettingsBloc>().add(SettingsEvent.setPeriodicAutokillInterval(result));
    }
  }
}
