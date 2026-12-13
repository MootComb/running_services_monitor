import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:running_services_monitor/bloc/home_bloc/home_bloc.dart';
import 'package:running_services_monitor/bloc/app_filter_bloc/app_filter_bloc.dart';
import 'package:running_services_monitor/bloc/settings_bloc/settings_bloc.dart';
import 'package:running_services_monitor/core/dependency_injection/dependency_injection.dart';
import 'package:running_services_monitor/core/extensions.dart';
import 'package:running_services_monitor/screens/widgets/common/loading_indicator.dart';
import 'package:running_services_monitor/screens/widgets/home/app_filter_sheet.dart';
import 'package:running_services_monitor/screens/widgets/home/autokill_button.dart';
import 'package:running_services_monitor/screens/widgets/home/search_field.dart';

class HomeAppBarActions extends StatelessWidget {
  final TextEditingController searchController;
  final VoidCallback onToggleSearch;
  final VoidCallback onClearAndCloseSearch;

  const HomeAppBarActions({
    super.key,
    required this.searchController,
    required this.onToggleSearch,
    required this.onClearAndCloseSearch,
  });

  @override
  Widget build(BuildContext context) {
    return BlocSelector<SettingsBloc, SettingsState, ({List<String> actions, List<String> hidden})>(
      bloc: getIt<SettingsBloc>(),
      selector: (state) => (actions: state.settings.toolbarActions, hidden: state.settings.toolbarHidden),
      builder: (context, data) {
        final visible = data.actions.where((a) => !data.hidden.contains(a));
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final action in visible) _buildAction(context, action),
          ],
        );
      },
    );
  }

  Widget _buildAction(BuildContext context, String action) {
    return switch (action) {
      'search' => BlocSelector<HomeBloc, HomeState, ({bool shizukuReady, bool isSearching})>(
          bloc: getIt<HomeBloc>(),
          selector: (state) => (shizukuReady: state.value.shizukuReady, isSearching: state.value.isSearching),
          builder: (context, data) {
            if (!data.shizukuReady) return const SizedBox.shrink();
            return IconButton(
              icon: Icon(data.isSearching ? Icons.close : Icons.search),
              onPressed: () {
                if (!data.isSearching) {
                  onToggleSearch();
                } else {
                  searchController.clear();
                  onClearAndCloseSearch();
                }
              },
              tooltip: data.isSearching ? context.loc.closeSearch : context.loc.search,
            );
          },
        ),
      'refresh' => BlocSelector<HomeBloc, HomeState, ({bool shizukuReady, bool isLoading, bool hasApps})>(
          bloc: getIt<HomeBloc>(),
          selector: (state) {
            final isLoading = state.mapOrNull(loading: (_) => true) ?? false;
            return (shizukuReady: state.value.shizukuReady, isLoading: isLoading, hasApps: state.value.allApps.isNotEmpty);
          },
          builder: (context, data) {
            if (!data.shizukuReady) return const SizedBox.shrink();
            return IconButton(
              icon: data.isLoading ? const SizedBox(width: 30, height: 30, child: LoadingIndicator()) : const Icon(Icons.refresh),
              onPressed: data.isLoading ? null : () => getIt<HomeBloc>().add(const HomeEvent.loadData()),
              tooltip: context.loc.refresh,
            );
          },
        ),
      'autokill' => const AutokillButton(),
      'filter' => IconButton(
          tooltip: context.loc.whitelistBlacklist,
          icon: const Icon(Icons.tune),
          onPressed: () => AppFilterSheet.show(context, getIt<HomeBloc>().state.value.allApps),
        ),
      'monitor' => IconButton(
          tooltip: context.loc.monitor,
          icon: const Icon(Icons.monitor_heart_outlined),
          onPressed: () => context.push('/monitor'),
        ),
      'settings' => IconButton(
          tooltip: context.loc.settings,
          icon: const Icon(Icons.settings_outlined),
          onPressed: () => context.push('/settings'),
        ),
      _ => const SizedBox.shrink(),
    };
  }
}
