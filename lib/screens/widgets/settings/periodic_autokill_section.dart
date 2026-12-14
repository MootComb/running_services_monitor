import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:running_services_monitor/bloc/settings_bloc/settings_bloc.dart';
import 'package:running_services_monitor/core/dependency_injection/dependency_injection.dart';

class PeriodicAutokillSection extends StatelessWidget {
  const PeriodicAutokillSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocSelector<SettingsBloc, SettingsState, ({bool enabled, int seconds})>(
      bloc: getIt<SettingsBloc>(),
      selector: (state) => (
        enabled: state.settings.periodicAutokillEnabled,
        seconds: state.settings.periodicAutokillIntervalSeconds,
      ),
      builder: (context, data) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Periodic autokill'),
              value: data.enabled,
              onChanged: (v) => getIt<SettingsBloc>().add(SettingsEvent.setPeriodicAutokillEnabled(v)),
            ),
            if (data.enabled)
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Interval (seconds)'),
                subtitle: Text(_formatSeconds(data.seconds)),
                trailing: const Icon(Icons.edit),
                onTap: () => _editInterval(context, data.seconds),
              ),
          ],
        );
      },
    );
  }

  String _formatSeconds(int totalSeconds) {
    final d = Duration(seconds: totalSeconds);
    if (d.inHours > 0) return '${d.inHours}h ${d.inMinutes % 60}m';
    if (d.inMinutes > 0) return '${d.inMinutes}m ${d.inSeconds % 60}s';
    if (d.inSeconds > 0) return '${d.inSeconds}s';
    return '${totalSeconds}s';
  }

  Future<void> _editInterval(BuildContext context, int currentSeconds) async {
    final ctrl = TextEditingController(text: currentSeconds.toString());
    final result = await showDialog<int?>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Interval (seconds)'),
        content: TextField(
          controller: ctrl,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: const InputDecoration(labelText: 'Seconds (e.g. 0.001)'),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          FilledButton(
            onPressed: () {
              final v = double.tryParse(ctrl.text.replaceAll(',', '.')) ?? 0;
              final ms = (v * 1000).round();
              Navigator.pop(ctx, ms > 0 ? (ms / 1000).ceil() : 60);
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
