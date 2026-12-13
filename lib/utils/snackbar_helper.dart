import 'package:flutter/material.dart';
import 'package:running_services_monitor/bloc/settings_bloc/settings_bloc.dart';
import 'package:running_services_monitor/core/dependency_injection/dependency_injection.dart';

class SnackBarHelper {
  static bool _enabled() {
    try {
      return getIt<SettingsBloc>().state.settings.showSnackBars;
    } catch (_) {
      return true;
    }
  }

  static void showInfo(BuildContext context, String message) {
    _show(context, message);
  }

  static void showSuccess(BuildContext context, String message) {
    _show(context, message);
  }

  static void showError(BuildContext context, String message, {String? actionLabel}) {
    _show(context, message, actionLabel: actionLabel);
  }

  static void showLoading(BuildContext context, String message) {
    if (!_enabled()) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Row(
        children: [
          const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white)),
          const SizedBox(width: 12),
          Expanded(child: Text(message)),
        ],
      ),
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      duration: const Duration(seconds: 1),
    ));
  }

  static void _show(BuildContext context, String message, {String? actionLabel}) {
    if (!_enabled()) return;
    final colorScheme = Theme.of(context).colorScheme;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Row(
        children: [
          Icon(Icons.info_outline, color: colorScheme.onInverseSurface, size: 20),
          const SizedBox(width: 12),
          Expanded(child: Text(message, style: TextStyle(color: colorScheme.onInverseSurface))),
        ],
      ),
      backgroundColor: colorScheme.inverseSurface,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      action: actionLabel != null ? SnackBarAction(label: actionLabel, textColor: colorScheme.inversePrimary, onPressed: () {}) : null,
    ));
  }
}
