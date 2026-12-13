import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:running_services_monitor/bloc/settings_bloc/settings_bloc.dart';
import 'package:running_services_monitor/core/dependency_injection/dependency_injection.dart';
import 'package:running_services_monitor/models/system_ram_info.dart';
import '../ram/ram_bar.dart';

class HomeRamBarGate extends StatelessWidget {
  final SystemRamInfo ramInfo;
  final bool isLoading;

  const HomeRamBarGate({super.key, required this.ramInfo, required this.isLoading});

  @override
  Widget build(BuildContext context) {
    return BlocSelector<SettingsBloc, SettingsState, bool>(
      bloc: getIt<SettingsBloc>(),
      selector: (state) => state.settings.showDeviceMemory,
      builder: (context, show) {
        if (!show) return const SizedBox.shrink();
        return RamBar(ramInfo: ramInfo, isLoading: isLoading);
      },
    );
  }
}
