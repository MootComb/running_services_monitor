import 'package:flutter/material.dart';
import 'package:running_services_monitor/bloc/app_filter_bloc/app_filter_bloc.dart';
import 'package:running_services_monitor/core/app_styles.dart';
import 'package:running_services_monitor/core/dependency_injection/dependency_injection.dart';
import 'package:running_services_monitor/core/extensions.dart';
import 'package:running_services_monitor/models/app_filter_entry.dart';
import 'package:running_services_monitor/models/service_info.dart';
import '../common/app_icon.dart';
import '../common/app_name_text.dart';

class AppFilterTile extends StatelessWidget {
  final AppProcessInfo app;
  final AppFilterMode mode;
  final bool selected;
  final bool selectionMode;
  final ValueChanged<String> onLongPress;
  final ValueChanged<String> onToggle;
  final ValueChanged<AppFilterMode> onModeChanged;

  const AppFilterTile({
    super.key,
    required this.app,
    required this.mode,
    required this.selected,
    required this.selectionMode,
    required this.onLongPress,
    required this.onToggle,
    required this.onModeChanged,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      selected: selected,
      leading: selectionMode
          ? Checkbox(value: selected, onChanged: (_) => onToggle(app.packageName))
          : AppIcon(appInfo: app, size: 36),
      title: AppNameText(packageName: app.packageName, maxLines: 1, overflow: TextOverflow.ellipsis, style: AppStyles.titleStyle),
      subtitle: Text(app.packageName, maxLines: 1, overflow: TextOverflow.ellipsis, style: AppStyles.captionStyle),
      onTap: selectionMode ? () => onToggle(app.packageName) : null,
      onLongPress: () => onLongPress(app.packageName),
      trailing: PopupMenuButton<AppFilterMode>(
        tooltip: context.loc.whitelistBlacklist,
        initialValue: mode,
        onSelected: onModeChanged,
        itemBuilder: (context) => [
          PopupMenuItem(value: AppFilterMode.none, child: Text(context.loc.none)),
          PopupMenuItem(value: AppFilterMode.whitelist, child: Text(context.loc.whitelist)),
          PopupMenuItem(value: AppFilterMode.blacklist, child: Text(context.loc.blacklist)),
        ],
        child: Icon(
          switch (mode) {
            AppFilterMode.none => Icons.remove_circle_outline,
            AppFilterMode.whitelist => Icons.check_circle,
            AppFilterMode.blacklist => Icons.block,
          },
        ),
      ),
    );
  }
}
