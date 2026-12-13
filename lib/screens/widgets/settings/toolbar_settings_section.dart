import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:running_services_monitor/bloc/settings_bloc/settings_bloc.dart';
import 'package:running_services_monitor/core/app_styles.dart';
import 'package:running_services_monitor/core/dependency_injection/dependency_injection.dart';
import 'package:running_services_monitor/core/extensions.dart';

class ToolbarSettingsSection extends StatelessWidget {
  const ToolbarSettingsSection({super.key});

  static const allActions = ['search', 'refresh', 'autokill', 'filter', 'monitor', 'settings'];

  @override
  Widget build(BuildContext context) {
    return BlocSelector<SettingsBloc, SettingsState, ({List<String> actions, List<String> hidden})>(
      bloc: getIt<SettingsBloc>(),
      selector: (state) => (actions: state.settings.toolbarActions, hidden: state.settings.toolbarHidden),
      builder: (context, data) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(context.loc.toolbar, style: AppStyles.titleStyle.copyWith(fontWeight: FontWeight.bold)),
            ReorderableListView(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              onReorder: (oldIndex, newIndex) {
                final list = List<String>.from(data.actions);
                if (newIndex > oldIndex) newIndex--;
                final item = list.removeAt(oldIndex);
                list.insert(newIndex, item);
                getIt<SettingsBloc>().add(SettingsEvent.setToolbarActions(list));
              },
              children: [
                for (final action in data.actions)
                  SwitchListTile(
                    key: ValueKey(action),
                    contentPadding: EdgeInsets.zero,
                    title: Text(actionLabel(context, action)),
                    value: !data.hidden.contains(action),
                    onChanged: (v) {
                      final hidden = List<String>.from(data.hidden);
                      if (v) {
                        hidden.remove(action);
                      } else {
                        hidden.add(action);
                      }
                      getIt<SettingsBloc>().add(SettingsEvent.setToolbarHidden(hidden));
                    },
                  ),
              ],
            ),
          ],
        );
      },
    );
  }

  String actionLabel(BuildContext context, String action) {
    return switch (action) {
      'search' => context.loc.search,
      'refresh' => context.loc.refresh,
      'autokill' => context.loc.autokill,
      'filter' => context.loc.whitelistBlacklist,
      'monitor' => context.loc.monitor,
      'settings' => context.loc.settings,
      _ => action,
    };
  }
}
