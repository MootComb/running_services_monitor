import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:running_services_monitor/bloc/app_filter_bloc/app_filter_bloc.dart';
import 'package:running_services_monitor/core/app_styles.dart';
import 'package:running_services_monitor/core/dependency_injection/dependency_injection.dart';
import 'package:running_services_monitor/core/extensions.dart';
import 'package:running_services_monitor/models/app_filter_entry.dart';
import 'package:running_services_monitor/models/service_info.dart';
import '../common/app_icon.dart';
import '../common/app_name_text.dart';

class AppFilterSheet extends StatelessWidget {
  final List<AppProcessInfo> apps;

  const AppFilterSheet({super.key, required this.apps});

  static Future<void> show(BuildContext context, List<AppProcessInfo> apps) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => BlocProvider.value(
        value: getIt<AppFilterBloc>(),
        child: AppFilterSheet(apps: apps),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.7,
      minChildSize: 0.3,
      maxChildSize: 0.95,
      expand: false,
      builder: (context, scrollController) => Container(
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
        ),
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.symmetric(vertical: 12),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.onSurfaceVariant.withValues(alpha: 0.4),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Text(context.loc.whitelistBlacklist, style: AppStyles.titleStyle.copyWith(fontSize: 18)),
                  const Spacer(),
                  IconButton(icon: const Icon(Icons.close), onPressed: () => Navigator.pop(context)),
                ],
              ),
            ),
            const Divider(),
            Expanded(
              child: apps.isEmpty
                  ? Center(
                      child: Padding(
                        padding: AppStyles.padding24,
                        child: Text(context.loc.noAppsFound, style: AppStyles.bodyStyle),
                      ),
                    )
                  : BlocSelector<AppFilterBloc, AppFilterState, Map<String, AppFilterEntry>>(
                      selector: (state) => state.entries,
                      builder: (context, entries) {
                        return ListView.builder(
                          controller: scrollController,
                          itemCount: apps.length,
                          itemBuilder: (context, index) {
                            final app = apps[index];
                            final mode = entries[app.packageName]?.mode ?? AppFilterMode.none;
                            return ListTile(
                              leading: AppIcon(appInfo: app, size: 36),
                              title: AppNameText(
                                packageName: app.packageName,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: AppStyles.titleStyle,
                              ),
                              subtitle: Text(
                                app.packageName,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: AppStyles.captionStyle,
                              ),
                              trailing: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  PopupMenuButton<AppFilterMode>(
                                    tooltip: context.loc.whitelistBlacklist,
                                    initialValue: mode,
                                    onSelected: (m) => getIt<AppFilterBloc>().add(AppFilterEvent.setMode(app.packageName, m)),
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
                                ],
                              ),
                            );
                          },
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
