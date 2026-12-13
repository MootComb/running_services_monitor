import 'package:flutter/material.dart';
import 'package:running_services_monitor/core/app_styles.dart';
import 'package:running_services_monitor/core/extensions.dart';
import 'package:running_services_monitor/models/system_ram_info.dart';

class RamBar extends StatelessWidget {
  final SystemRamInfo ramInfo;
  final bool isLoading;

  const RamBar({super.key, required this.ramInfo, this.isLoading = false});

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
              Text('${used ~/ 1024} / ${total ~/ 1024} MB', style: AppStyles.captionStyle),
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
