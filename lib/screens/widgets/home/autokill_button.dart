import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:running_services_monitor/bloc/app_filter_bloc/app_filter_bloc.dart';
import 'package:running_services_monitor/bloc/home_bloc/home_bloc.dart';
import 'package:running_services_monitor/bloc/settings_bloc/settings_bloc.dart';
import 'package:running_services_monitor/core/extensions.dart';
import 'package:running_services_monitor/core/dependency_injection/dependency_injection.dart';
import 'package:running_services_monitor/services/autokill_service.dart';
import 'package:running_services_monitor/utils/snackbar_helper.dart';

class AutokillButton extends StatelessWidget {
  const AutokillButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 20),
      child: IconButton(
        tooltip: context.loc.autokill,
        icon: const Icon(Icons.cleaning_services),
        onPressed: () async {
          final apps = getIt<HomeBloc>().state.value.allApps;
          final filter = getIt<AppFilterBloc>().state.entries;
          final mode = getIt<SettingsBloc>().state.settings.autokillMode;
          final killed = await getIt<AutokillService>().killAllExcept(apps, filter, mode);
          if (context.mounted) {
            SnackBarHelper.showInfo(context, '${context.loc.autokillDone}: $killed');
            getIt<HomeBloc>().add(const HomeEvent.loadData(silent: true, notify: false));
          }
        },
      ),
    );
  }
}
