part of 'app_control_bloc.dart';

@freezed
sealed class AppControlEvent with _$AppControlEvent {
  const factory AppControlEvent.disable(String packageName) = _Disable;
  const factory AppControlEvent.enable(String packageName) = _Enable;
  const factory AppControlEvent.freeze(String packageName) = _Freeze;
  const factory AppControlEvent.unfreeze(String packageName) = _Unfreeze;
  const factory AppControlEvent.uninstall(String packageName, { @Default(false) bool keepData }) = _Uninstall;
  const factory AppControlEvent.grantPermission(String packageName, String permission) = _GrantPermission;
  const factory AppControlEvent.revokePermission(String packageName, String permission) = _RevokePermission;
  const factory AppControlEvent.setAppOp(String packageName, String op, String mode) = _SetAppOp;
  const factory AppControlEvent.reset() = _Reset;
}
