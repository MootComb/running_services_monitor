part of 'app_control_bloc.dart';

@freezed
sealed class AppControlState with _$AppControlState {
  const factory AppControlState.initial() = _Initial;
  const factory AppControlState.running() = _Running;
  const factory AppControlState.success({required String action, required String packageName}) = _Success;
  const factory AppControlState.error({required String message}) = _Error;
}
