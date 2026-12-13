import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:running_services_monitor/bloc/app_filter_bloc/app_filter_bloc.dart';
import 'package:running_services_monitor/core/app_styles.dart';
import 'package:running_services_monitor/core/dependency_injection/dependency_injection.dart';
import 'package:running_services_monitor/core/extensions.dart';
import 'package:running_services_monitor/models/app_filter_entry.dart';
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
                TextButton(
                  onPressed: () => applyBulk(context, AppFilterMode.whitelist),
                  child: Text(context.loc.whitelist),
                ),
                TextButton(
                  onPressed: () => applyBulk(context, AppFilterMode.blacklist),
                  child: Text(context.loc.blacklist),
                ),
              ],
            ),
          ),
        Expanded(
          child: BlocSelector<AppFilterBloc, AppFilterState, Map<String, AppFilterEntry>>(
            selector: (state) => state.entries,
            builder: (context, entries) {
              return ListView.builder(
                controller: widget.scrollController,
                itemCount: widget.apps.length,
                itemBuilder: (context, index) {
                  final app = widget.apps[index];
                  final mode = entries[app.packageName]?.mode ?? AppFilterMode.none;
                  return AppFilterTile(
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
          ),
        ),
      ],
    );
  }

  void applyBulk(BuildContext context, AppFilterMode mode) {
    for (final pkg in selected) {
      getIt<AppFilterBloc>().add(AppFilterEvent.setMode(pkg, mode));
    }
    setState(() { selectionMode = false; selected.clear(); });
  }
}
