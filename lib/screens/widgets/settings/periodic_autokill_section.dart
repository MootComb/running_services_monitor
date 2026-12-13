import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:running_services_monitor/bloc/settings_bloc/settings_bloc.dart';
import 'package:running_services_monitor/core/dependency_injection/dependency_injection.dart';

class PeriodicAutokillSection extends StatelessWidget {
  const PeriodicAutokillSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocSelector<SettingsBloc, SettingsState, ({bool enabled, int minutes})>(
      bloc: getIt<SettingsBloc>(),
      selector: (state) => (
        enabled: state.settings.periodicAutokillEnabled,
        minutes: state.settings.periodicAutokillIntervalMinutes,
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
                title: const Text('Interval (minutes)'),
                trailing: DropdownButton<int>(
                  value: _nearest(data.minutes),
                  items: const [15, 30, 60, 120, 240]
                      .map((m) => DropdownMenuItem(value: m, child: Text('$m')))
                      .toList(),
                  onChanged: (v) {
                    if (v != null) {
                      getIt<SettingsBloc>().add(SettingsEvent.setPeriodicAutokillInterval(v));
                    }
                  },
                ),
              ),
          ],
        );
      },
    );
  }

  int _nearest(int minutes) {
    const options = [15, 30, 60, 120, 240];
    var best = options.first;
    for (final o in options) {
      if ((o - minutes).abs() < (best - minutes).abs()) best = o;
    }
    return best;
  }
}
