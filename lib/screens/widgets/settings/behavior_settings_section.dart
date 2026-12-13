import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:running_services_monitor/bloc/settings_bloc/settings_bloc.dart';
import 'package:running_services_monitor/core/dependency_injection/dependency_injection.dart';
import 'package:running_services_monitor/core/extensions.dart';
import 'package:running_services_monitor/models/app_settings.dart';

class BehaviorSettingsSection extends StatelessWidget {
  const BehaviorSettingsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocSelector<SettingsBloc, SettingsState, ({bool snackBars, bool deviceMemory, bool alwaysShowFiltered, AutokillMode autokillMode})>(
      bloc: getIt<SettingsBloc>(),
      selector: (state) => (
        snackBars: state.settings.showSnackBars,
        deviceMemory: state.settings.showDeviceMemory,
        alwaysShowFiltered: state.settings.alwaysShowFiltered,
        autokillMode: state.settings.autokillMode,
      ),
      builder: (context, data) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(context.loc.showSnackBars),
              value: data.snackBars,
              onChanged: (v) => getIt<SettingsBloc>().add(SettingsEvent.setShowSnackBars(v)),
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(context.loc.showDeviceMemory),
              value: data.deviceMemory,
              onChanged: (v) => getIt<SettingsBloc>().add(SettingsEvent.setShowDeviceMemory(v)),
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(context.loc.alwaysShowFiltered),
              value: data.alwaysShowFiltered,
              onChanged: (v) => getIt<SettingsBloc>().add(SettingsEvent.setAlwaysShowFiltered(v)),
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(context.loc.autokillMode),
              subtitle: SegmentedButton<AutokillMode>(
                segments: [
                  ButtonSegment(value: AutokillMode.blacklist, label: Text(context.loc.blacklist)),
                  ButtonSegment(value: AutokillMode.allExceptWhitelist, label: Text(context.loc.allExceptWhitelist)),
                ],
                selected: {data.autokillMode},
                onSelectionChanged: (s) => getIt<SettingsBloc>().add(SettingsEvent.setAutokillMode(s.first)),
              ),
            ),
          ],
        );
      },
    );
  }
}
