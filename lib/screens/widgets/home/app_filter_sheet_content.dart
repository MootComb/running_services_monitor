import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:running_services_monitor/bloc/app_filter_bloc/app_filter_bloc.dart';
import 'package:running_services_monitor/bloc/app_info_bloc/app_info_bloc.dart';
import 'package:running_services_monitor/bloc/settings_bloc/settings_bloc.dart';
import 'package:running_services_monitor/core/app_styles.dart';
import 'package:running_services_monitor/core/dependency_injection/dependency_injection.dart';
import 'package:running_services_monitor/core/extensions.dart';
import 'package:running_services_monitor/models/app_filter_entry.dart';
import 'package:running_services_monitor/models/app_info_state_model.dart';
import 'package:running_services_monitor/models/service_info.dart';
import 'app_filter_tile.dart';

class AppFilterSheetContent extends StatefulWidget {
  final List<AppProcessInfo> apps;
  final ScrollController scrollController;

  const AppFilterSheetContent({super.key, required this.apps, required this.scrollController});

  @override
  State<AppFilterSheetContent> createState() => AppFilterSheetContentState();
}

class AppFilterSheetContentState extends State<AppFilterSheetContent> {
  final Set<String> selected = {};
  bool selectionMode = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (selectionMode)
          Padding(
            padding: AppStyles.padding16,
            child: Row(
              children: [
                TextButton(onPressed: () => setState(() { selectionMode = false; selected.clear(); }), child: Text(context.loc.cancel)),
                const Spacer(),
                TextButton(onPressed: () => applyBulk(context, AppFilterMode.whitelist), child: Text(context.loc.whitelist)),
                TextButton(onPressed: () => applyBulk(context, AppFilterMode.blacklist), child: Text(context.loc.blacklist)),
              ],
            ),
          ),
        Expanded(
          child: BlocSelector<AppFilterBloc, AppFilterState, Map<String, AppFilterEntry>>(
            selector: (state) => state.entries,
            builder: (context, entries) {
              return BlocSelector<SettingsBloc, SettingsState, bool>(
                bloc: getIt<SettingsBloc>(),
                selector: (state) => state.settings.alwaysShowFiltered,
                builder: (context, alwaysShow) {
                  return BlocSelector<AppInfoBloc, AppInfoState, Map<String, CachedAppInfo>>(
                    bloc: getIt<AppInfoBloc>(),
                    selector: (state) => state.value.cachedApps,
                    builder: (context, cachedApps) {
                      final list = buildList(widget.apps, entries, cachedApps, alwaysShow);
                      return ListView.builder(
                        controller: widget.scrollController,
                        itemCount: list.length,
                        itemBuilder: (context, index) {
                          final app = list[index];
                          final mode = entries[app.packageName]?.mode ?? AppFilterMode.none;
                          return AppFilterTile(
                            key: ValueKey(app.packageName),
                            app: app,
                            mode: mode,
                            selected: selected.contains(app.packageName),
                            selectionMode: selectionMode,
                            onLongPress: (pkg) => setState(() { selectionMode = true; selected.add(pkg); }),
                            onToggle: (pkg) => setState(() { selected.contains(pkg) ? selected.remove(pkg) : selected.add(pkg); }),
                            onModeChanged: (m) => getIt<AppFilterBloc>().add(AppFilterEvent.setMode(app.packageName, m)),
                          );
                        },
                      );
                    },
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }

  List<AppProcessInfo> buildList(List<AppProcessInfo> running, Map<String, AppFilterEntry> entries, Map<String, CachedAppInfo> cached, bool alwaysShow) {
    final map = <String, AppProcessInfo>{for (final a in running) a.packageName: a};
    if (alwaysShow) {
      for (final entry in entries.entries) {
        if (entry.value.mode == AppFilterMode.none) continue;
        if (map.containsKey(entry.key)) continue;
        final c = cached[entry.key];
        map[entry.key] = AppProcessInfo(packageName: entry.key, services: const [], pids: const [], totalRamInKb: 0, hasServices: false, isCoreApp: false, isSystemApp: c?.isSystemApp ?? false);
      }
    }
    final list = map.values.toList();
    list.sort((a, b) {
      final aMode = entries[a.packageName]?.mode ?? AppFilterMode.none;
      final bMode = entries[b.packageName]?.mode ?? AppFilterMode.none;
      final aRank = aMode == AppFilterMode.none ? 1 : 0;
      final bRank = bMode == AppFilterMode.none ? 1 : 0;
      if (aRank != bRank) return aRank.compareTo(bRank);
      return a.packageName.compareTo(b.packageName);
    });
    return list;
  }

  void applyBulk(BuildContext context, AppFilterMode mode) {
    for (final pkg in selected) {
      getIt<AppFilterBloc>().add(AppFilterEvent.setMode(pkg, mode));
    }
    setState(() { selectionMode = false; selected.clear(); });
  }
}
