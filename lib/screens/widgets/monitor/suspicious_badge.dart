import 'package:flutter/material.dart';

class SuspiciousBadge extends StatelessWidget {
  final String? reason;

  const SuspiciousBadge({super.key, this.reason});

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: reason ?? 'suspicious',
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
        decoration: BoxDecoration(color: Colors.red.withValues(alpha: 0.15), borderRadius: BorderRadius.circular(4)),
        child: const Text('suspicious', style: TextStyle(color: Colors.red, fontSize: 10)),
      ),
    );
  }
}
