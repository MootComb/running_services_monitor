import 'package:running_services_monitor/l10n/gen/app_localizations.dart';
import 'package:running_services_monitor/l10n/gen/l10n_keys.dart';

extension LocResolver on AppLocalizations {
  String resolve(String? key) {
    if (key == null) return '';
    switch (key) {
      case L10nKeys.shizukuNotRunning:
        return shizukuNotRunning;
      case L10nKeys.permissionDeniedShizuku:
        return permissionDeniedShizuku;
      case L10nKeys.failedToInitialize:
        return failedToInitialize;
      case L10nKeys.errorInitializingShizuku:
        return errorInitializingShizuku;
      case L10nKeys.errorLoadingData:
        return errorLoadingData;
      case L10nKeys.loadingApps:
        return loadingApps;
      case L10nKeys.refreshedSuccessfully:
        return refreshedSuccessfully;
      case L10nKeys.checkingPermissions:
        return checkingPermissions;
      default:
        return key;
    }
  }
}
