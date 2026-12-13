// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80
// InjectableConfigGenerator
// ignore_for_file: type=lint
// coverage:ignore-file
// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../../bloc/about_bloc/about_bloc.dart' as _i204;
import '../../bloc/app_control_bloc/app_control_bloc.dart' as _i500;
import '../../bloc/app_filter_bloc/app_filter_bloc.dart' as _i501;
import '../../bloc/app_info_bloc/app_info_bloc.dart' as _i340;
import '../../bloc/command_log_bloc/command_log_bloc.dart' as _i725;
import '../../bloc/home_bloc/home_bloc.dart' as _i98;
import '../../bloc/home_ui_bloc/home_ui_bloc.dart' as _i465;
import '../../bloc/jobs_bloc/jobs_bloc.dart' as _i502;
import '../../bloc/language_bloc/language_bloc.dart' as _i663;
import '../../bloc/meminfo_bloc/meminfo_bloc.dart' as _i414;
import '../../bloc/network_bloc/network_bloc.dart' as _i503;
import '../../bloc/persistence_bloc/persistence_bloc.dart' as _i504;
import '../../bloc/process_tree_bloc/process_tree_bloc.dart' as _i505;
import '../../bloc/security_status_bloc/security_status_bloc.dart' as _i506;
import '../../bloc/settings_bloc/settings_bloc.dart' as _i507;
import '../../bloc/stats_bloc/stats_bloc.dart' as _i990;
import '../../bloc/stop_service_bloc/stop_service_bloc.dart' as _i256;
import '../../bloc/timeline_bloc/timeline_bloc.dart' as _i508;
import '../../bloc/useful_commands_bloc/useful_commands_bloc.dart' as _i756;
import '../../bloc/wakelock_bloc/wakelock_bloc.dart' as _i509;
import '../../bloc/working_mode_bloc/working_mode_bloc.dart' as _i552;
import '../../services/app_control_service.dart' as _i510;
import '../../services/app_info_service.dart' as _i825;
import '../../services/autokill_service.dart' as _i511;
import '../../services/changelog_service.dart' as _i963;
import '../../services/command_log_service.dart' as _i404;
import '../../services/contributors_service.dart' as _i773;
import '../../services/jobs_service.dart' as _i512;
import '../../services/linux_process_service.dart' as _i513;
import '../../services/network_service.dart' as _i514;
import '../../services/persistence_service.dart' as _i515;
import '../../services/process_service.dart' as _i622;
import '../../services/security_status_service.dart' as _i516;
import '../../services/shizuku_api.g.dart' as _i660;
import '../../services/shizuku_service.dart' as _i842;
import '../../services/timeline_service.dart' as _i517;
import '../../services/wakelock_service.dart' as _i518;
import '../theme/theme_bloc.dart' as _i118;
import 'dependency_module.dart' as _i241;

extension GetItInjectableX on _i174.GetIt {
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final dependencyModule = _$DependencyModule();
    gh.factory<_i660.ShizukuHostApi>(() => dependencyModule.api);
    gh.lazySingleton<_i465.HomeUiBloc>(() => _i465.HomeUiBloc());
    gh.lazySingleton<_i663.LanguageBloc>(() => _i663.LanguageBloc());
    gh.lazySingleton<_i990.StatsBloc>(() => _i990.StatsBloc());
    gh.lazySingleton<_i756.UsefulCommandsBloc>(() => _i756.UsefulCommandsBloc());
    gh.lazySingleton<_i118.ThemeBloc>(() => _i118.ThemeBloc());
    gh.lazySingleton<_i507.SettingsBloc>(() => _i507.SettingsBloc());
    gh.lazySingleton<_i501.AppFilterBloc>(() => _i501.AppFilterBloc());
    gh.lazySingleton<_i517.TimelineService>(() => _i517.TimelineService());
    gh.lazySingleton<_i825.AppInfoService>(() => _i825.AppInfoService());
    gh.lazySingleton<_i963.ChangelogService>(() => _i963.ChangelogService());
    gh.lazySingleton<_i404.CommandLogService>(
      () => _i404.CommandLogService(),
      dispose: (i) => i.dispose(),
    );
    gh.lazySingleton<_i773.ContributorsService>(() => _i773.ContributorsService());
    gh.lazySingleton<_i340.AppInfoBloc>(() => _i340.AppInfoBloc(gh<_i825.AppInfoService>()));
    gh.lazySingleton<_i842.ShizukuService>(
      () => _i842.ShizukuService(
        gh<_i404.CommandLogService>(),
        gh<_i660.ShizukuHostApi>(),
      ),
    );
    gh.lazySingleton<_i513.LinuxProcessService>(() => _i513.LinuxProcessService(gh<_i842.ShizukuService>()));
    gh.lazySingleton<_i518.WakelockService>(() => _i518.WakelockService(gh<_i842.ShizukuService>()));
    gh.lazySingleton<_i512.JobsService>(() => _i512.JobsService(gh<_i842.ShizukuService>()));
    gh.lazySingleton<_i515.PersistenceService>(() => _i515.PersistenceService(gh<_i842.ShizukuService>()));
    gh.lazySingleton<_i516.SecurityStatusService>(() => _i516.SecurityStatusService(gh<_i842.ShizukuService>()));
    gh.lazySingleton<_i514.NetworkService>(() => _i514.NetworkService(gh<_i842.ShizukuService>()));
    gh.lazySingleton<_i510.AppControlService>(() => _i510.AppControlService(gh<_i842.ShizukuService>()));
    gh.lazySingleton<_i204.AboutBloc>(
      () => _i204.AboutBloc(
        gh<_i773.ContributorsService>(),
        gh<_i842.ShizukuService>(),
        gh<_i963.ChangelogService>(),
      ),
    );
    gh.lazySingleton<_i622.ProcessService>(() => _i622.ProcessService(gh<_i842.ShizukuService>()));
    gh.lazySingleton<_i511.AutokillService>(() => _i511.AutokillService(gh<_i622.ProcessService>()));
    gh.factory<_i414.MeminfoBloc>(() => _i414.MeminfoBloc(gh<_i622.ProcessService>()));
    gh.factory<_i256.StopServiceBloc>(() => _i256.StopServiceBloc(gh<_i622.ProcessService>(), gh<_i517.TimelineService>()));
    gh.factory<_i500.AppControlBloc>(() => _i500.AppControlBloc(gh<_i510.AppControlService>()));
    gh.lazySingleton<_i725.CommandLogBloc>(
      () => _i725.CommandLogBloc(
        gh<_i404.CommandLogService>(),
        gh<_i842.ShizukuService>(),
      ),
    );
    gh.lazySingleton<_i552.WorkingModeBloc>(() => _i552.WorkingModeBloc(gh<_i842.ShizukuService>()));
    gh.lazySingleton<_i505.ProcessTreeBloc>(() => _i505.ProcessTreeBloc(gh<_i513.LinuxProcessService>()));
    gh.lazySingleton<_i509.WakelockBloc>(() => _i509.WakelockBloc(gh<_i518.WakelockService>(), gh<_i517.TimelineService>()));
    gh.lazySingleton<_i502.JobsBloc>(() => _i502.JobsBloc(gh<_i512.JobsService>(), gh<_i517.TimelineService>()));
    gh.lazySingleton<_i504.PersistenceBloc>(() => _i504.PersistenceBloc(gh<_i515.PersistenceService>()));
    gh.lazySingleton<_i506.SecurityStatusBloc>(() => _i506.SecurityStatusBloc(gh<_i516.SecurityStatusService>()));
    gh.lazySingleton<_i503.NetworkBloc>(() => _i503.NetworkBloc(gh<_i514.NetworkService>(), gh<_i517.TimelineService>()));
    gh.lazySingleton<_i508.TimelineBloc>(() => _i508.TimelineBloc(gh<_i517.TimelineService>()));
    gh.lazySingleton<_i98.HomeBloc>(
      () => _i98.HomeBloc(
        gh<_i842.ShizukuService>(),
        gh<_i622.ProcessService>(),
        gh<_i507.SettingsBloc>(),
        gh<_i517.TimelineService>(),
      ),
    );
    return this;
  }
}

class _$DependencyModule extends _i241.DependencyModule {}
