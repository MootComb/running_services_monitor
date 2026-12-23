import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:running_services_monitor/bloc/home_bloc/home_bloc.dart';
import 'package:running_services_monitor/bloc/network_bloc/network_bloc.dart';
import 'package:running_services_monitor/bloc/home_ui_bloc/home_ui_bloc.dart';
import 'package:running_services_monitor/bloc/working_mode_bloc/working_mode_bloc.dart';
import 'package:running_services_monitor/l10n/gen/l10n_keys.dart';
import 'package:running_services_monitor/bloc/app_info_bloc/app_info_bloc.dart';
import 'package:running_services_monitor/bloc/settings_bloc/settings_bloc.dart';
import 'package:running_services_monitor/bloc/app_filter_bloc/app_filter_bloc.dart';
import 'package:running_services_monitor/core/dependency_injection/dependency_injection.dart';
import 'package:running_services_monitor/core/extensions.dart';
import 'package:running_services_monitor/utils/snackbar_helper.dart';
import 'widgets/settings/shizuku_permission_dialog.dart';
import 'widgets/home/home_body.dart';
import 'widgets/home/search_field.dart';
import 'widgets/home/app_count_tab.dart';
import 'widgets/home/home_app_bar_actions.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => HomeScreenState();
}

class HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  late final HomeBloc homeBloc;
  late final HomeUiBloc homeUiBloc;

  TabController? tabController;
  final TextEditingController searchController = TextEditingController();
  bool showCoreApps = false;

  @override
  void initState() {
    super.initState();
    getIt<NetworkBloc>().add(const NetworkEvent.load());
    homeBloc = getIt<HomeBloc>();
    homeUiBloc = getIt<HomeUiBloc>();

    showCoreApps = homeBloc.state.value.showCoreApps;
    initTabController();

    searchController.addListener(() {
      homeBloc.add(HomeEvent.updateSearchQuery(searchController.text.toLowerCase()));
    });
  }

  void initTabController() {
    tabController?.dispose();
    tabController = TabController(length: showCoreApps ? 5 : 4, vsync: this);
    tabController!.addListener(() {
      if (!tabController!.indexIsChanging) {
        homeUiBloc.add(HomeUiEvent.tabChanged(tabController!.index));
      }
    });
  }

  @override
  void dispose() {
    tabController?.dispose();
    searchController.dispose();
    super.dispose();
  }

  void showShizukuSetupDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => ShizukuPermissionDialog(
        type: ShizukuDialogType.setup,
        onRetry: () {
          Navigator.of(context).pop();
          homeBloc.add(const HomeEvent.initializeShizuku());
        },
      ),
    );
  }

  void showPermissionDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => ShizukuPermissionDialog(
        onRetry: () {
          Navigator.of(context).pop();
          homeBloc.add(const HomeEvent.initializeShizuku());
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: homeBloc),
        BlocProvider.value(value: homeUiBloc),
        BlocProvider.value(value: getIt<AppFilterBloc>()),
      ],
      child: BlocSelector<HomeBloc, HomeState, bool>(
        bloc: homeBloc,
        selector: (state) => state.value.isSearching,
        builder: (context, isSearching) {
          return PopScope(
            canPop: !isSearching,
            onPopInvokedWithResult: (didPop, _) {
              if (didPop || !isSearching) return;
              searchController.clear();
              homeBloc.add(const HomeEvent.toggleSearch());
            },
            child: Scaffold(
        appBar: AppBar(
          bottom: HomeAppBarBottom(
            homeBloc: homeBloc,
            searchController: searchController,
            tabController: tabController,
            showCoreApps: showCoreApps,
          ),
          actions: [
            HomeAppBarActions(
              searchController: searchController,
              onToggleSearch: () => homeBloc.add(const HomeEvent.toggleSearch()),
              onClearAndCloseSearch: () => homeBloc.add(const HomeEvent.toggleSearch()),
            ),
          ],
        ),
        body: MultiBlocListener(
          listeners: [
            BlocListener<SettingsBloc, SettingsState>(
              bloc: getIt<SettingsBloc>(),
              listenWhen: (prev, curr) => prev.settings.autoRefreshEnabled != curr.settings.autoRefreshEnabled || prev.settings.autoRefreshInterval != curr.settings.autoRefreshInterval,
              listener: (context, s) {
                final home = getIt<HomeBloc>();
                if (s.settings.autoRefreshEnabled && !home.state.value.isAutoUpdateEnabled) {
                  home.add(const HomeEvent.toggleAutoUpdate());
                } else if (!s.settings.autoRefreshEnabled && home.state.value.isAutoUpdateEnabled) {
                  home.add(const HomeEvent.toggleAutoUpdate());
                } else if (s.settings.autoRefreshEnabled && home.state.value.isAutoUpdateEnabled) {
                  home.add(HomeEvent.setAutoUpdateInterval(s.settings.autoRefreshInterval));
                }
              },
            ),
            BlocListener<HomeBloc, HomeState>(
              listenWhen: (previous, current) => current.maybeWhen(success: (_, toast) => toast != null, orElse: () => false),
              listener: (context, state) {
                final toast = state.maybeWhen(success: (_, t) => t, orElse: () => null);
                if (toast != null && context.mounted) {
                  SnackBarHelper.showSuccess(context, context.loc.resolve(toast));
                }
              },
            ),
            BlocListener<HomeBloc, HomeState>(
              listenWhen: (previous, current) => previous.value.showCoreApps != current.value.showCoreApps,
              listener: (context, state) {
                setState(() {
                  showCoreApps = state.value.showCoreApps;
                  initTabController();
                });
              },
            ),
            BlocListener<HomeBloc, HomeState>(
              listener: (context, state) {
                state.maybeWhen(
                  failure: (value, message) {
                    if (message == L10nKeys.shizukuNotRunning) {
                      showShizukuSetupDialog();
                    } else if (message == L10nKeys.permissionDeniedShizuku || message == L10nKeys.failedToInitialize) {
                      showPermissionDialog();
                    }
                  },
                  orElse: () {},
                );
              },
            ),
            BlocListener<HomeBloc, HomeState>(
              listenWhen: (previous, current) => !previous.value.shizukuReady && current.value.shizukuReady,
              listener: (context, state) {
                final mode = getIt<WorkingModeBloc>().state.value.currentMode?.name;
                getIt<AppInfoBloc>().add(AppInfoEvent.loadAllApps(mode: mode));
              },
            ),
          ],
          child: NotificationListener<UserScrollNotification>(
            onNotification: (notification) {
              final UiScrollDirection direction;
              if (notification.direction == ScrollDirection.forward) {
                direction = UiScrollDirection.forward;
              } else if (notification.direction == ScrollDirection.reverse) {
                direction = UiScrollDirection.reverse;
              } else {
                direction = UiScrollDirection.idle;
              }
              homeUiBloc.add(HomeUiEvent.scrollDirectionChanged(direction));
              return false;
            },
            child: HomeBody(tabController: tabController!),
          ),
        ),
      ),
            ),
          );
        },
      ),
    );
  }
}

class HomeAppBarBottom extends StatelessWidget implements PreferredSizeWidget {
  final HomeBloc homeBloc;
  final TextEditingController searchController;
  final TabController? tabController;
  final bool showCoreApps;

  const HomeAppBarBottom({
    super.key,
    required this.homeBloc,
    required this.searchController,
    required this.tabController,
    required this.showCoreApps,
  });

  @override
  Size get preferredSize => const Size.fromHeight(56);

  @override
  Widget build(BuildContext context) {
    return BlocSelector<HomeBloc, HomeState, bool>(
      bloc: homeBloc,
      selector: (state) => state.value.isSearching,
      builder: (context, isSearching) {
        return isSearching
            ? SearchField(controller: searchController)
            : HomeTabBar(tabController: tabController, showCoreApps: showCoreApps);
      },
    );
  }
}

class HomeTabBar extends StatelessWidget {
  final TabController? tabController;
  final bool showCoreApps;

  const HomeTabBar({super.key, required this.tabController, required this.showCoreApps});

  @override
  Widget build(BuildContext context) {
    return TabBar(
      controller: tabController,
      isScrollable: true,
      tabAlignment: TabAlignment.start,
      tabs: [
        AppCountTab(label: context.loc.all, filter: (app, cached) => true),
        AppCountTab(
          label: context.loc.user,
          filter: (app, cached) {
            if (cached != null) return !cached.isSystemApp;
            return app.isSystemApp == false;
          },
        ),
        AppCountTab(
          label: context.loc.system,
          filter: (app, cached) {
            if (cached != null) return cached.isSystemApp;
            return app.isSystemApp == true;
          },
        ),
        if (showCoreApps) AppCountTab(label: context.loc.core, filter: (app, cached) => app.isCoreApp),
        Tab(child: Text(context.loc.stats)),
      ],
    );
  }
}
