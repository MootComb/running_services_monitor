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
    if (!_enabled()) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }

  static void showSuccess(BuildContext context, String message) {
    if (!_enabled()) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message), backgroundColor: Colors.green.shade700));
  }

  static void showError(BuildContext context, String message, {String? actionLabel}) {
    if (!_enabled()) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(message),
      backgroundColor: Colors.red.shade700,
      action: actionLabel != null ? SnackBarAction(label: actionLabel, onPressed: () {}) : null,
    ));
  }

  static void showLoading(BuildContext context, String message) {
    if (!_enabled()) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message), duration: const Duration(seconds: 1)));
  }
}
