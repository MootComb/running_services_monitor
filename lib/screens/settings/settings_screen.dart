import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:running_services_monitor/bloc/settings_bloc/settings_bloc.dart';
import 'package:running_services_monitor/core/theme/theme_bloc.dart';
import 'package:running_services_monitor/core/app_styles.dart';
import 'package:running_services_monitor/core/dependency_injection/dependency_injection.dart';
import 'package:running_services_monitor/core/extensions.dart';
import 'package:running_services_monitor/core/constants.dart';
import 'package:running_services_monitor/bloc/about_bloc/about_bloc.dart';
import 'package:running_services_monitor/models/app_settings.dart';
import 'package:running_services_monitor/utils/url_launcher_helper.dart';
import 'package:running_services_monitor/screens/widgets/about/about_info_tile.dart';
import 'package:running_services_monitor/screens/widgets/about/changelog_list_tile.dart';
import 'package:running_services_monitor/screens/widgets/about/contributor_list_tile.dart';
import 'package:running_services_monitor/screens/diagnostics_screen.dart';
import 'package:running_services_monitor/screens/widgets/settings/behavior_settings_section.dart';
import 'package:running_services_monitor/screens/widgets/settings/toolbar_settings_section.dart';
import 'package:running_services_monitor/screens/widgets/settings/periodic_autokill_section.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.loc.settings, style: AppStyles.headlineStyle)),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        children: [
          _section(context, context.loc.themeSection),
          BlocBuilder<ThemeBloc, AppThemeMode>(
            bloc: getIt<ThemeBloc>(),
            builder: (context, mode) {
              return SegmentedButton<AppThemeMode>(
                segments: [
                  ButtonSegment(value: AppThemeMode.system, label: Text(context.loc.followSystem), icon: const Icon(Icons.brightness_auto)),
                  ButtonSegment(value: AppThemeMode.light, label: Text(context.loc.themeLight), icon: const Icon(Icons.light_mode)),
                  ButtonSegment(value: AppThemeMode.dark, label: Text(context.loc.themeDark), icon: const Icon(Icons.dark_mode)),
                ],
                selected: {mode},
                onSelectionChanged: (s) => getIt<ThemeBloc>().add(ThemeEvent.setTheme(mode: s.first)),
              );
            },
          ),
          AppStyles.spacingH24,
          _section(context, context.loc.autoUpdate),
          BlocBuilder<SettingsBloc, SettingsState>(
            bloc: getIt<SettingsBloc>(),
            builder: (context, state) {
              final s = state.settings;
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(context.loc.autoUpdate),
                    value: s.autoRefreshEnabled,
                    onChanged: (v) => getIt<SettingsBloc>().add(SettingsEvent.setAutoRefreshEnabled(v)),
                  ),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(context.loc.interval),
                    subtitle: Text(_formatDuration(s.autoRefreshInterval)),
                    trailing: const Icon(Icons.edit),
                    onTap: () => _editInterval(context, s.autoRefreshInterval),
                  ),
                ],
              );
            },
          ),
          AppStyles.spacingH24,
          _section(context, context.loc.appDetailsSections),
          BlocBuilder<SettingsBloc, SettingsState>(
            bloc: getIt<SettingsBloc>(),
            builder: (context, state) {
              final s = state.settings;
              return SegmentedButton<AppControlMode>(
                segments: [
                  ButtonSegment(value: AppControlMode.off, label: Text(context.loc.none)),
                  ButtonSegment(value: AppControlMode.top, label: Text(context.loc.appControlTop)),
                  ButtonSegment(value: AppControlMode.tab, label: Text(context.loc.appControlTab)),
                ],
                selected: {s.appControlMode},
                onSelectionChanged: (sel) => getIt<SettingsBloc>().add(SettingsEvent.setAppControlMode(sel.first)),
              );
            },
          ),
          AppStyles.spacingH24,
          _section(context, context.loc.confirmations),
          BlocBuilder<SettingsBloc, SettingsState>(
            bloc: getIt<SettingsBloc>(),
            builder: (context, state) {
              return SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(context.loc.showConfirmations),
                value: state.settings.showConfirmations,
                onChanged: (v) => getIt<SettingsBloc>().add(SettingsEvent.setShowConfirmations(v)),
              );
            },
          ),
          AppStyles.spacingH24,
          _section(context, context.loc.processTree),
          BlocBuilder<SettingsBloc, SettingsState>(
            bloc: getIt<SettingsBloc>(),
            builder: (context, state) {
              final s = state.settings;
              return Column(
                children: [
                  SwitchListTile(contentPadding: EdgeInsets.zero, title: Text(context.loc.processTree), value: s.showProcessTree, onChanged: (v) => getIt<SettingsBloc>().add(SettingsEvent.setShowSection('tree', v))),
                  SwitchListTile(contentPadding: EdgeInsets.zero, title: Text(context.loc.wakelocks), value: s.showWakelocks, onChanged: (v) => getIt<SettingsBloc>().add(SettingsEvent.setShowSection('wakelocks', v))),
                  SwitchListTile(contentPadding: EdgeInsets.zero, title: Text(context.loc.jobs), value: s.showJobs, onChanged: (v) => getIt<SettingsBloc>().add(SettingsEvent.setShowSection('jobs', v))),
                  SwitchListTile(contentPadding: EdgeInsets.zero, title: Text(context.loc.persistence), value: s.showPersistence, onChanged: (v) => getIt<SettingsBloc>().add(SettingsEvent.setShowSection('persistence', v))),
                  SwitchListTile(contentPadding: EdgeInsets.zero, title: Text(context.loc.security), value: s.showSecurity, onChanged: (v) => getIt<SettingsBloc>().add(SettingsEvent.setShowSection('security', v))),
                  SwitchListTile(contentPadding: EdgeInsets.zero, title: Text(context.loc.network), value: s.showNetwork, onChanged: (v) => getIt<SettingsBloc>().add(SettingsEvent.setShowSection('network', v))),
                  SwitchListTile(contentPadding: EdgeInsets.zero, title: Text(context.loc.timeline), value: s.showTimeline, onChanged: (v) => getIt<SettingsBloc>().add(SettingsEvent.setShowSection('timeline', v))),
                ],
              );
            },
          ),
          AppStyles.spacingH24,
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(context.loc.diagnostics),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const DiagnosticsScreen())),
          ),
          AppStyles.spacingH24,
          AppStyles.spacingH24,
          const BehaviorSettingsSection(),
          AppStyles.spacingH24,
          const ToolbarSettingsSection(),
          AppStyles.spacingH24,
          const PeriodicAutokillSection(),

          _section(context, 'Notifications'),
          BlocSelector<SettingsBloc, SettingsState, bool>(
            bloc: getIt<SettingsBloc>(),
            selector: (s) => s.settings.showSnackBars,
            builder: (context, enabled) => SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Show snackbar notifications'),
              value: enabled,
              onChanged: (v) => getIt<SettingsBloc>().add(SettingsEvent.setShowSnackBars(v)),
            ),
          ),

          _section(context, 'Device memory'),
          BlocSelector<SettingsBloc, SettingsState, bool>(
            bloc: getIt<SettingsBloc>(),
            selector: (s) => s.settings.showDeviceMemory,
            builder: (context, enabled) => SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Show device memory section'),
              value: enabled,
              onChanged: (v) => getIt<SettingsBloc>().add(SettingsEvent.setShowDeviceMemory(v)),
            ),
          ),

          _section(context, 'Autokill mode'),
          BlocSelector<SettingsBloc, SettingsState, AutokillMode>(
            bloc: getIt<SettingsBloc>(),
            selector: (s) => s.settings.autokillMode,
            builder: (context, mode) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: SegmentedButton<AutokillMode>(
                segments: const [
                  ButtonSegment(value: AutokillMode.blacklist, label: Text('Blacklist')),
                  ButtonSegment(value: AutokillMode.allExceptWhitelist, label: Text('Not whitelist')),
                ],
                selected: {mode},
                onSelectionChanged: (s) => getIt<SettingsBloc>().add(SettingsEvent.setAutokillMode(s.first)),
              ),
            ),
          ),
          _section(context, context.loc.about),
          BlocBuilder<AboutBloc, AboutState>(
            bloc: getIt<AboutBloc>()..add(const AboutEvent.started()),
            builder: (context, state) {
              if (state.isLoading) return const Padding(padding: EdgeInsets.all(16), child: Center(child: CircularProgressIndicator()));
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AboutInfoTile(
                    icon: Icons.email,
                    title: context.loc.email,
                    subtitle: AppConstants.developerEmail,
                    onTap: () => UrlLauncherHelper.launchExternalUrl('mailto:${AppConstants.developerEmail}'),
                  ),
                  AboutInfoTile(
                    icon: Icons.code,
                    title: context.loc.sourceCode,
                    subtitle: AppConstants.sourceCodeUrl,
                    onTap: () => UrlLauncherHelper.launchExternalUrl(AppConstants.sourceCodeUrl),
                  ),
                  AppStyles.spacingH16,
                  if (state.contributors.isNotEmpty) ...[
                    Text(context.loc.contributors, style: AppStyles.titleStyle.copyWith(fontWeight: FontWeight.bold, fontSize: 16)),
                    AppStyles.spacingH8,
                    ...state.contributors.map((c) => ContributorListTile(contributor: c)),
                  ],
                  AppStyles.spacingH16,
                  if (state.changelogs.isNotEmpty) ...[
                    Text(context.loc.changelog, style: AppStyles.titleStyle.copyWith(fontWeight: FontWeight.bold, fontSize: 16)),
                    AppStyles.spacingH8,
                    ...state.changelogs.map((c) => ChangelogListTile(changelog: c)),
                  ],
                  AppStyles.spacingH24,
                  Center(
                    child: Text(
                      context.loc.madeInBangladesh,
                      style: AppStyles.bodyStyle.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _section(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(title, style: AppStyles.titleStyle.copyWith(fontWeight: FontWeight.bold)),
    );
  }

  String _formatDuration(Duration d) {
    if (d.inMilliseconds < 1000) return '${d.inMilliseconds} ms';
    return '${d.inSeconds} s';
  }

  Future<void> _editInterval(BuildContext context, Duration current) async {
    final ctrl = TextEditingController(text: current.inMilliseconds.toString());
    final unit = ValueNotifier<String>(current.inMilliseconds % 1000 == 0 ? 's' : 'ms');
    final result = await showDialog<Duration?>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(context.loc.interval),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: ctrl,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: context.loc.value),
            ),
            AppStyles.spacingH8,
            ValueListenableBuilder<String>(
              valueListenable: unit,
              builder: (context, u, _) => SegmentedButton<String>(
                segments: const [
                  ButtonSegment(value: 'ms', label: Text('ms')),
                  ButtonSegment(value: 's', label: Text('s')),
                ],
                selected: {u},
                onSelectionChanged: (v) => unit.value = v.first,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text(context.loc.cancel)),
          FilledButton(
            onPressed: () {
              final v = int.tryParse(ctrl.text) ?? 0;
              final ms = unit.value == 's' ? v * 1000 : v;
              Navigator.pop(ctx, Duration(milliseconds: ms > 0 ? ms : 3000));
            },
            child: Text(context.loc.ok),
          ),
        ],
      ),
    );
    if (result != null) {
      getIt<SettingsBloc>().add(SettingsEvent.setAutoRefreshInterval(result));
    }
  }
}
