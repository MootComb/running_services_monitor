import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:running_services_monitor/bloc/home_bloc/home_bloc.dart';
import 'package:running_services_monitor/bloc/stop_service_bloc/stop_service_bloc.dart';
import 'package:running_services_monitor/bloc/settings_bloc/settings_bloc.dart';
import 'package:running_services_monitor/core/app_styles.dart';
import 'package:running_services_monitor/core/dependency_injection/dependency_injection.dart';
import 'package:running_services_monitor/core/extensions.dart';
import 'package:running_services_monitor/l10n/gen/l10n_keys.dart';
import 'package:running_services_monitor/models/service_info.dart';
import 'package:running_services_monitor/utils/format_utils.dart';
import 'package:running_services_monitor/utils/snackbar_helper.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../common/app_icon.dart';
import '../common/app_name_text.dart';
import '../common/status_badge.dart';

class AppListItem extends StatelessWidget {
  final AppProcessInfo appInfo;
  final int tabIndex;

  const AppListItem({super.key, required this.appInfo, required this.tabIndex});

  @override
  Widget build(BuildContext context) {
    final loc = context.loc;
    final processCount = appInfo.processCount;
    final serviceCount = appInfo.services.length;
    final subtitleText = buildSubtitleText(loc, serviceCount, processCount);

    return ListTile(
      leading: Hero(tag: 'app-icon-$tabIndex-${appInfo.packageName}', child: AppIcon(appInfo: appInfo, size: 40)),
      title: AppNameText(packageName: appInfo.packageName, maxLines: 1, overflow: TextOverflow.ellipsis, style: AppStyles.titleStyle),
      subtitle: AppListItemSubtitle(appInfo: appInfo, subtitleText: subtitleText),
      trailing: Padding(
        padding: const EdgeInsets.only(right: 0),
        child: IconButton(
          visualDensity: VisualDensity.compact,
          icon: const Icon(Icons.stop_circle_outlined),
          tooltip: loc.stopAllServices,
          onPressed: appInfo.isCoreApp || appInfo.pids.isEmpty ? null : () => stop(context),
        ),
      ),
      onTap: () => onTap(context),
    );
  }

  void onTap(BuildContext context) {
    context.push('/app-details', extra: {'packageName': appInfo.packageName, 'tabIndex': tabIndex});
  }

  Future<void> stop(BuildContext context) async {
    final loc = context.loc;
    final showConf = getIt<SettingsBloc>().state.settings.showConfirmations;
    if (showConf) {
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: Text(loc.stopAllServicesConfirm),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(appInfo.packageName, style: AppStyles.titleStyle.copyWith(fontWeight: FontWeight.bold)),
              AppStyles.spacingH8,
              Text(loc.stopServiceWarning, style: AppStyles.bodyStyle),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.of(dialogContext).pop(false), child: Text(loc.cancel)),
            const SizedBox(width: 8),
            FilledButton(onPressed: () => Navigator.of(dialogContext).pop(true), child: Text(loc.stop)),
          ],
        ),
      );
      if (confirmed != true || !context.mounted) return;
    }
    final bloc = getIt<StopServiceBloc>();
    bloc.add(StopServiceEvent.stopAllServices(packageName: appInfo.packageName));
    final done = await bloc.stream.firstWhere(
      (s) => s.maybeWhen(success: (_, __, ___) => true, error: (_) => true, orElse: () => false),
      orElse: () => bloc.state,
    );
    if (!context.mounted) return;
    done.when(
      initial: () {},
      stopping: (_, __) {},
      success: (packageName, serviceName, pid) {
        SnackBarHelper.showSuccess(context, loc.allServicesStopped);
        if (packageName != null) getIt<HomeBloc>().add(HomeEvent.removeApp(packageName));
      },
      error: (message) => SnackBarHelper.showError(context, loc.resolve(message)),
    );
  }

  String buildSubtitleText(dynamic loc, int serviceCount, int processCount) {
    final hasService = serviceCount > 0;
    final hasProcess = processCount > 0;
    if (hasService && hasProcess) return loc.service_process_string(serviceCount, processCount);
    if (hasService) return loc.service_string(serviceCount);
    if (hasProcess) return loc.process_string(processCount);
    return '';
  }
}

class AppListItemSubtitle extends StatelessWidget {
  final AppProcessInfo appInfo;
  final String subtitleText;

  const AppListItemSubtitle({super.key, required this.appInfo, required this.subtitleText});

  @override
  Widget build(BuildContext context) {
    final users = <String>{};
    if (appInfo.user != null && appInfo.user!.isNotEmpty) users.add(appInfo.user!);
    for (final service in appInfo.services) users.add(service.user);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(subtitleText, style: Theme.of(context).textTheme.bodySmall),
            const Spacer(),
            BlocSelector<HomeBloc, HomeState, bool>(
              bloc: getIt<HomeBloc>(),
              selector: (state) => state.value.isLoadingRam && appInfo.totalRamInKb <= 0,
              builder: (context, showSkeleton) => Skeletonizer(
                enabled: showSkeleton,
                child: Text(showSkeleton ? '00.0 MB' : appInfo.totalRamInKb.formatRam(), style: AppStyles.captionStyle),
              ),
            ),
          ],
        ),
        AppStyles.spacingH4,
        Wrap(
          spacing: 4,
          runSpacing: 2,
          children: [
            if (appInfo.isActive) StatusBadge(label: context.loc.active, color: Colors.green),
            if (appInfo.isCached) StatusBadge(label: context.loc.cached, color: Colors.grey),
            if (appInfo.hasServices) StatusBadge(label: context.loc.services, color: Colors.blue),
            for (final user in users) StatusBadge(label: '${context.loc.user} $user', color: Colors.indigo),
          ],
        ),
      ],
    );
  }
}
