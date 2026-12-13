import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:running_services_monitor/bloc/home_bloc/home_bloc.dart';
import 'package:running_services_monitor/bloc/settings_bloc/settings_bloc.dart';
import 'package:running_services_monitor/core/app_styles.dart';
import 'package:running_services_monitor/core/dependency_injection/dependency_injection.dart';
import 'package:running_services_monitor/core/extensions.dart';
import 'package:running_services_monitor/models/system_ram_info.dart';

class RamBar extends StatelessWidget {
  const RamBar({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocSelector<SettingsBloc, SettingsState, bool>(
      bloc: getIt<SettingsBloc>(),
      selector: (state) => state.settings.showDeviceMemory,
      builder: (context, show) {
        if (!show) return const SizedBox.shrink();
        return BlocSelector<HomeBloc, HomeState, SystemRamInfo>(
          bloc: getIt<HomeBloc>(),
          selector: (state) => state.value.systemRamInfo,
          builder: (context, ramInfo) => _RamBarBody(ramInfo: ramInfo),
        );
      },
    );
  }
}

class _RamBarBody extends StatelessWidget {
  final SystemRamInfo ramInfo;

  const _RamBarBody({required this.ramInfo});

  @override
  Widget build(BuildContext context) {
    final loc = context.loc;
    final total = ramInfo.totalRamKb;
    final used = ramInfo.usedRamKb;
    final free = total - used;
    final usedFraction = total > 0 ? (used / total).clamp(0.0, 1.0) : 0.0;
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(loc.deviceMemory, style: AppStyles.titleStyle.copyWith(fontWeight: FontWeight.w500)),
              const Spacer(),
              Text('${ramInfo.usedRamKb ~/ 1024} / ${ramInfo.totalRamKb ~/ 1024} MB', style: AppStyles.captionStyle),
            ],
          ),
          AppStyles.spacingH8,
          LinearProgressIndicator(
            value: usedFraction,
            minHeight: 8,
            backgroundColor: Colors.grey.shade300,
            valueColor: AlwaysStoppedAnimation<Color>(usedFraction > 0.85 ? Colors.red : Colors.blue),
          ),
          AppStyles.spacingH8,
          Row(
            children: [
              Text('${loc.used}: ${(used ~/ 1024)} MB', style: AppStyles.captionStyle),
              const SizedBox(width: 16),
              Text('${loc.free}: ${(free ~/ 1024)} MB', style: AppStyles.captionStyle),
            ],
          ),
        ],
      ),
    );
  }
}
