// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'app_control_bloc.dart';

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError('It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.');

mixin _$AppControlEvent {}

abstract class $AppControlEventCopyWith<$Res> {
  factory $AppControlEventCopyWith(AppControlEvent value, $Res Function(AppControlEvent) then) = _$AppControlEventCopyWithImpl<$Res, AppControlEvent>;
}

class _$AppControlEventCopyWithImpl<$Res, $Val extends AppControlEvent> implements $AppControlEventCopyWith<$Res> {
  _$AppControlEventCopyWithImpl(this._value, this._then);
  final $Val _value;
  final $Res Function($Val) _then;
}

abstract class _$$DisableImplCopyWith<$Res> {
  factory _$$DisableImplCopyWith(_$DisableImpl value, $Res Function(_$DisableImpl) then) = __$$DisableImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String packageName});
}

class __$$DisableImplCopyWithImpl<$Res> extends _$AppControlEventCopyWithImpl<$Res, _$DisableImpl> implements _$$DisableImplCopyWith<$Res> {
  __$$DisableImplCopyWithImpl(_$DisableImpl _value, $Res Function(_$DisableImpl) _then) : super(_value, _then);
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? packageName = null}) {
    return _then(_$DisableImpl(packageName: null == packageName ? _value.packageName : packageName as String));
  }
}

class _$DisableImpl implements _Disable {
  const _$DisableImpl({required this.packageName});
  @override
  final String packageName;
  @override
  String toString() => 'AppControlEvent.disable(packageName: $packageName)';
  @override
  bool operator ==(Object other) => identical(this, other) || (other.runtimeType == runtimeType && other is _$DisableImpl && (identical(other.packageName, packageName) || other.packageName == packageName));
  @override
  int get hashCode => Object.hash(runtimeType, packageName);
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  _$$DisableImplCopyWith<_$DisableImpl> get copyWith => __$$DisableImplCopyWithImpl<_$DisableImpl>(this, _$identity);
}

abstract class _Disable implements AppControlEvent {
  const factory _Disable({required final String packageName}) = _$DisableImpl;
  String get packageName;
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DisableImplCopyWith<_$DisableImpl> get copyWith => throw _privateConstructorUsedError;
}

abstract class _$$EnableImplCopyWith<$Res> {
  factory _$$EnableImplCopyWith(_$EnableImpl value, $Res Function(_$EnableImpl) then) = __$$EnableImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String packageName});
}

class __$$EnableImplCopyWithImpl<$Res> extends _$AppControlEventCopyWithImpl<$Res, _$EnableImpl> implements _$$EnableImplCopyWith<$Res> {
  __$$EnableImplCopyWithImpl(_$EnableImpl _value, $Res Function(_$EnableImpl) _then) : super(_value, _then);
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? packageName = null}) {
    return _then(_$EnableImpl(packageName: null == packageName ? _value.packageName : packageName as String));
  }
}

class _$EnableImpl implements _Enable {
  const _$EnableImpl({required this.packageName});
  @override
  final String packageName;
  @override
  String toString() => 'AppControlEvent.enable(packageName: $packageName)';
  @override
  bool operator ==(Object other) => identical(this, other) || (other.runtimeType == runtimeType && other is _$EnableImpl && (identical(other.packageName, packageName) || other.packageName == packageName));
  @override
  int get hashCode => Object.hash(runtimeType, packageName);
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  _$$EnableImplCopyWith<_$EnableImpl> get copyWith => __$$EnableImplCopyWithImpl<_$EnableImpl>(this, _$identity);
}

abstract class _Enable implements AppControlEvent {
  const factory _Enable({required final String packageName}) = _$EnableImpl;
  String get packageName;
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$EnableImplCopyWith<_$EnableImpl> get copyWith => throw _privateConstructorUsedError;
}

abstract class _$$FreezeImplCopyWith<$Res> {
  factory _$$FreezeImplCopyWith(_$FreezeImpl value, $Res Function(_$FreezeImpl) then) = __$$FreezeImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String packageName});
}

class __$$FreezeImplCopyWithImpl<$Res> extends _$AppControlEventCopyWithImpl<$Res, _$FreezeImpl> implements _$$FreezeImplCopyWith<$Res> {
  __$$FreezeImplCopyWithImpl(_$FreezeImpl _value, $Res Function(_$FreezeImpl) _then) : super(_value, _then);
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? packageName = null}) {
    return _then(_$FreezeImpl(packageName: null == packageName ? _value.packageName : packageName as String));
  }
}

class _$FreezeImpl implements _Freeze {
  const _$FreezeImpl({required this.packageName});
  @override
  final String packageName;
  @override
  String toString() => 'AppControlEvent.freeze(packageName: $packageName)';
  @override
  bool operator ==(Object other) => identical(this, other) || (other.runtimeType == runtimeType && other is _$FreezeImpl && (identical(other.packageName, packageName) || other.packageName == packageName));
  @override
  int get hashCode => Object.hash(runtimeType, packageName);
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  _$$FreezeImplCopyWith<_$FreezeImpl> get copyWith => __$$FreezeImplCopyWithImpl<_$FreezeImpl>(this, _$identity);
}

abstract class _Freeze implements AppControlEvent {
  const factory _Freeze({required final String packageName}) = _$FreezeImpl;
  String get packageName;
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FreezeImplCopyWith<_$FreezeImpl> get copyWith => throw _privateConstructorUsedError;
}

abstract class _$$UnfreezeImplCopyWith<$Res> {
  factory _$$UnfreezeImplCopyWith(_$UnfreezeImpl value, $Res Function(_$UnfreezeImpl) then) = __$$UnfreezeImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String packageName});
}

class __$$UnfreezeImplCopyWithImpl<$Res> extends _$AppControlEventCopyWithImpl<$Res, _$UnfreezeImpl> implements _$$UnfreezeImplCopyWith<$Res> {
  __$$UnfreezeImplCopyWithImpl(_$UnfreezeImpl _value, $Res Function(_$UnfreezeImpl) _then) : super(_value, _then);
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? packageName = null}) {
    return _then(_$UnfreezeImpl(packageName: null == packageName ? _value.packageName : packageName as String));
  }
}

class _$UnfreezeImpl implements _Unfreeze {
  const _$UnfreezeImpl({required this.packageName});
  @override
  final String packageName;
  @override
  String toString() => 'AppControlEvent.unfreeze(packageName: $packageName)';
  @override
  bool operator ==(Object other) => identical(this, other) || (other.runtimeType == runtimeType && other is _$UnfreezeImpl && (identical(other.packageName, packageName) || other.packageName == packageName));
  @override
  int get hashCode => Object.hash(runtimeType, packageName);
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  _$$UnfreezeImplCopyWith<_$UnfreezeImpl> get copyWith => __$$UnfreezeImplCopyWithImpl<_$UnfreezeImpl>(this, _$identity);
}

abstract class _Unfreeze implements AppControlEvent {
  const factory _Unfreeze({required final String packageName}) = _$UnfreezeImpl;
  String get packageName;
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UnfreezeImplCopyWith<_$UnfreezeImpl> get copyWith => throw _privateConstructorUsedError;
}

abstract class _$$UninstallImplCopyWith<$Res> {
  factory _$$UninstallImplCopyWith(_$UninstallImpl value, $Res Function(_$UninstallImpl) then) = __$$UninstallImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String packageName, bool keepData});
}

class __$$UninstallImplCopyWithImpl<$Res> extends _$AppControlEventCopyWithImpl<$Res, _$UninstallImpl> implements _$$UninstallImplCopyWith<$Res> {
  __$$UninstallImplCopyWithImpl(_$UninstallImpl _value, $Res Function(_$UninstallImpl) _then) : super(_value, _then);
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? packageName = null, Object? keepData = null}) {
    return _then(_$UninstallImpl(
      packageName: null == packageName ? _value.packageName : packageName as String,
      keepData: null == keepData ? _value.keepData : keepData as bool,
    ));
  }
}

class _$UninstallImpl implements _Uninstall {
  const _$UninstallImpl({required this.packageName, this.keepData = false});
  @override
  final String packageName;
  @override
  @JsonKey()
  final bool keepData;
  @override
  String toString() => 'AppControlEvent.uninstall(packageName: $packageName, keepData: $keepData)';
  @override
  bool operator ==(Object other) => identical(this, other) || (other.runtimeType == runtimeType && other is _$UninstallImpl && (identical(other.packageName, packageName) || other.packageName == packageName) && (identical(other.keepData, keepData) || other.keepData == keepData));
  @override
  int get hashCode => Object.hash(runtimeType, packageName, keepData);
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  _$$UninstallImplCopyWith<_$UninstallImpl> get copyWith => __$$UninstallImplCopyWithImpl<_$UninstallImpl>(this, _$identity);
}

abstract class _Uninstall implements AppControlEvent {
  const factory _Uninstall({required final String packageName, final bool keepData}) = _$UninstallImpl;
  String get packageName;
  bool get keepData;
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UninstallImplCopyWith<_$UninstallImpl> get copyWith => throw _privateConstructorUsedError;
}

abstract class _$$GrantPermissionImplCopyWith<$Res> {
  factory _$$GrantPermissionImplCopyWith(_$GrantPermissionImpl value, $Res Function(_$GrantPermissionImpl) then) = __$$GrantPermissionImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String packageName, String permission});
}

class __$$GrantPermissionImplCopyWithImpl<$Res> extends _$AppControlEventCopyWithImpl<$Res, _$GrantPermissionImpl> implements _$$GrantPermissionImplCopyWith<$Res> {
  __$$GrantPermissionImplCopyWithImpl(_$GrantPermissionImpl _value, $Res Function(_$GrantPermissionImpl) _then) : super(_value, _then);
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? packageName = null, Object? permission = null}) {
    return _then(_$GrantPermissionImpl(
      packageName: null == packageName ? _value.packageName : packageName as String,
      permission: null == permission ? _value.permission : permission as String,
    ));
  }
}

class _$GrantPermissionImpl implements _GrantPermission {
  const _$GrantPermissionImpl({required this.packageName, required this.permission});
  @override
  final String packageName;
  @override
  final String permission;
  @override
  String toString() => 'AppControlEvent.grantPermission(packageName: $packageName, permission: $permission)';
  @override
  bool operator ==(Object other) => identical(this, other) || (other.runtimeType == runtimeType && other is _$GrantPermissionImpl && (identical(other.packageName, packageName) || other.packageName == packageName) && (identical(other.permission, permission) || other.permission == permission));
  @override
  int get hashCode => Object.hash(runtimeType, packageName, permission);
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  _$$GrantPermissionImplCopyWith<_$GrantPermissionImpl> get copyWith => __$$GrantPermissionImplCopyWithImpl<_$GrantPermissionImpl>(this, _$identity);
}

abstract class _GrantPermission implements AppControlEvent {
  const factory _GrantPermission({required final String packageName, required final String permission}) = _$GrantPermissionImpl;
  String get packageName;
  String get permission;
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GrantPermissionImplCopyWith<_$GrantPermissionImpl> get copyWith => throw _privateConstructorUsedError;
}

abstract class _$$RevokePermissionImplCopyWith<$Res> {
  factory _$$RevokePermissionImplCopyWith(_$RevokePermissionImpl value, $Res Function(_$RevokePermissionImpl) then) = __$$RevokePermissionImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String packageName, String permission});
}

class __$$RevokePermissionImplCopyWithImpl<$Res> extends _$AppControlEventCopyWithImpl<$Res, _$RevokePermissionImpl> implements _$$RevokePermissionImplCopyWith<$Res> {
  __$$RevokePermissionImplCopyWithImpl(_$RevokePermissionImpl _value, $Res Function(_$RevokePermissionImpl) _then) : super(_value, _then);
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? packageName = null, Object? permission = null}) {
    return _then(_$RevokePermissionImpl(
      packageName: null == packageName ? _value.packageName : packageName as String,
      permission: null == permission ? _value.permission : permission as String,
    ));
  }
}

class _$RevokePermissionImpl implements _RevokePermission {
  const _$RevokePermissionImpl({required this.packageName, required this.permission});
  @override
  final String packageName;
  @override
  final String permission;
  @override
  String toString() => 'AppControlEvent.revokePermission(packageName: $packageName, permission: $permission)';
  @override
  bool operator ==(Object other) => identical(this, other) || (other.runtimeType == runtimeType && other is _$RevokePermissionImpl && (identical(other.packageName, packageName) || other.packageName == packageName) && (identical(other.permission, permission) || other.permission == permission));
  @override
  int get hashCode => Object.hash(runtimeType, packageName, permission);
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  _$$RevokePermissionImplCopyWith<_$RevokePermissionImpl> get copyWith => __$$RevokePermissionImplCopyWithImpl<_$RevokePermissionImpl>(this, _$identity);
}

abstract class _RevokePermission implements AppControlEvent {
  const factory _RevokePermission({required final String packageName, required final String permission}) = _$RevokePermissionImpl;
  String get packageName;
  String get permission;
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RevokePermissionImplCopyWith<_$RevokePermissionImpl> get copyWith => throw _privateConstructorUsedError;
}

abstract class _$$SetAppOpImplCopyWith<$Res> {
  factory _$$SetAppOpImplCopyWith(_$SetAppOpImpl value, $Res Function(_$SetAppOpImpl) then) = __$$SetAppOpImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String packageName, String op, String mode});
}

class __$$SetAppOpImplCopyWithImpl<$Res> extends _$AppControlEventCopyWithImpl<$Res, _$SetAppOpImpl> implements _$$SetAppOpImplCopyWith<$Res> {
  __$$SetAppOpImplCopyWithImpl(_$SetAppOpImpl _value, $Res Function(_$SetAppOpImpl) _then) : super(_value, _then);
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? packageName = null, Object? op = null, Object? mode = null}) {
    return _then(_$SetAppOpImpl(
      packageName: null == packageName ? _value.packageName : packageName as String,
      op: null == op ? _value.op : op as String,
      mode: null == mode ? _value.mode : mode as String,
    ));
  }
}

class _$SetAppOpImpl implements _SetAppOp {
  const _$SetAppOpImpl({required this.packageName, required this.op, required this.mode});
  @override
  final String packageName;
  @override
  final String op;
  @override
  final String mode;
  @override
  String toString() => 'AppControlEvent.setAppOp(packageName: $packageName, op: $op, mode: $mode)';
  @override
  bool operator ==(Object other) => identical(this, other) || (other.runtimeType == runtimeType && other is _$SetAppOpImpl && (identical(other.packageName, packageName) || other.packageName == packageName) && (identical(other.op, op) || other.op == op) && (identical(other.mode, mode) || other.mode == mode));
  @override
  int get hashCode => Object.hash(runtimeType, packageName, op, mode);
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  _$$SetAppOpImplCopyWith<_$SetAppOpImpl> get copyWith => __$$SetAppOpImplCopyWithImpl<_$SetAppOpImpl>(this, _$identity);
}

abstract class _SetAppOp implements AppControlEvent {
  const factory _SetAppOp({required final String packageName, required final String op, required final String mode}) = _$SetAppOpImpl;
  String get packageName;
  String get op;
  String get mode;
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SetAppOpImplCopyWith<_$SetAppOpImpl> get copyWith => throw _privateConstructorUsedError;
}

abstract class _$$ResetImplCopyWith<$Res> {
  factory _$$ResetImplCopyWith(_$ResetImpl value, $Res Function(_$ResetImpl) then) = __$$ResetImplCopyWithImpl<$Res>;
}

class __$$ResetImplCopyWithImpl<$Res> extends _$AppControlEventCopyWithImpl<$Res, _$ResetImpl> implements _$$ResetImplCopyWith<$Res> {
  __$$ResetImplCopyWithImpl(_$ResetImpl _value, $Res Function(_$ResetImpl) _then) : super(_value, _then);
}

class _$ResetImpl implements _Reset {
  const _$ResetImpl();
  @override
  String toString() => 'AppControlEvent.reset()';
  @override
  bool operator ==(Object other) => identical(this, other) || (other.runtimeType == runtimeType && other is _$ResetImpl);
  @override
  int get hashCode => runtimeType.hashCode;
}

abstract class _Reset implements AppControlEvent {
  const factory _Reset() = _$ResetImpl;
}

mixin _$AppControlState {}

abstract class $AppControlStateCopyWith<$Res> {
  factory $AppControlStateCopyWith(AppControlState value, $Res Function(AppControlState) then) = _$AppControlStateCopyWithImpl<$Res, AppControlState>;
}

class _$AppControlStateCopyWithImpl<$Res, $Val extends AppControlState> implements $AppControlStateCopyWith<$Res> {
  _$AppControlStateCopyWithImpl(this._value, this._then);
  final $Val _value;
  final $Res Function($Val) _then;
}

abstract class _$$InitialImplCopyWith<$Res> {
  factory _$$InitialImplCopyWith(_$InitialImpl value, $Res Function(_$InitialImpl) then) = __$$InitialImplCopyWithImpl<$Res>;
}

class __$$InitialImplCopyWithImpl<$Res> extends _$AppControlStateCopyWithImpl<$Res, _$InitialImpl> implements _$$InitialImplCopyWith<$Res> {
  __$$InitialImplCopyWithImpl(_$InitialImpl _value, $Res Function(_$InitialImpl) _then) : super(_value, _then);
}

class _$InitialImpl implements _Initial {
  const _$InitialImpl();
  @override
  String toString() => 'AppControlState.initial()';
  @override
  bool operator ==(Object other) => identical(this, other) || (other.runtimeType == runtimeType && other is _$InitialImpl);
  @override
  int get hashCode => runtimeType.hashCode;
}

abstract class _Initial implements AppControlState {
  const factory _Initial() = _$InitialImpl;
}

abstract class _$$RunningImplCopyWith<$Res> {
  factory _$$RunningImplCopyWith(_$RunningImpl value, $Res Function(_$RunningImpl) then) = __$$RunningImplCopyWithImpl<$Res>;
}

class __$$RunningImplCopyWithImpl<$Res> extends _$AppControlStateCopyWithImpl<$Res, _$RunningImpl> implements _$$RunningImplCopyWith<$Res> {
  __$$RunningImplCopyWithImpl(_$RunningImpl _value, $Res Function(_$RunningImpl) _then) : super(_value, _then);
}

class _$RunningImpl implements _Running {
  const _$RunningImpl();
  @override
  String toString() => 'AppControlState.running()';
  @override
  bool operator ==(Object other) => identical(this, other) || (other.runtimeType == runtimeType && other is _$RunningImpl);
  @override
  int get hashCode => runtimeType.hashCode;
}

abstract class _Running implements AppControlState {
  const factory _Running() = _$RunningImpl;
}

abstract class _$$SuccessImplCopyWith<$Res> {
  factory _$$SuccessImplCopyWith(_$SuccessImpl value, $Res Function(_$SuccessImpl) then) = __$$SuccessImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String action, String packageName});
}

class __$$SuccessImplCopyWithImpl<$Res> extends _$AppControlStateCopyWithImpl<$Res, _$SuccessImpl> implements _$$SuccessImplCopyWith<$Res> {
  __$$SuccessImplCopyWithImpl(_$SuccessImpl _value, $Res Function(_$SuccessImpl) _then) : super(_value, _then);
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? action = null, Object? packageName = null}) {
    return _then(_$SuccessImpl(
      action: null == action ? _value.action : action as String,
      packageName: null == packageName ? _value.packageName : packageName as String,
    ));
  }
}

class _$SuccessImpl implements _Success {
  const _$SuccessImpl({required this.action, required this.packageName});
  @override
  final String action;
  @override
  final String packageName;
  @override
  String toString() => 'AppControlState.success(action: $action, packageName: $packageName)';
  @override
  bool operator ==(Object other) => identical(this, other) || (other.runtimeType == runtimeType && other is _$SuccessImpl && (identical(other.action, action) || other.action == action) && (identical(other.packageName, packageName) || other.packageName == packageName));
  @override
  int get hashCode => Object.hash(runtimeType, action, packageName);
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  _$$SuccessImplCopyWith<_$SuccessImpl> get copyWith => __$$SuccessImplCopyWithImpl<_$SuccessImpl>(this, _$identity);
}

abstract class _Success implements AppControlState {
  const factory _Success({required final String action, required final String packageName}) = _$SuccessImpl;
  String get action;
  String get packageName;
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SuccessImplCopyWith<_$SuccessImpl> get copyWith => throw _privateConstructorUsedError;
}

abstract class _$$ErrorImplCopyWith<$Res> {
  factory _$$ErrorImplCopyWith(_$ErrorImpl value, $Res Function(_$ErrorImpl) then) = __$$ErrorImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String message});
}

class __$$ErrorImplCopyWithImpl<$Res> extends _$AppControlStateCopyWithImpl<$Res, _$ErrorImpl> implements _$$ErrorImplCopyWith<$Res> {
  __$$ErrorImplCopyWithImpl(_$ErrorImpl _value, $Res Function(_$ErrorImpl) _then) : super(_value, _then);
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? message = null}) {
    return _then(_$ErrorImpl(message: null == message ? _value.message : message as String));
  }
}

class _$ErrorImpl implements _Error {
  const _$ErrorImpl({required this.message});
  @override
  final String message;
  @override
  String toString() => 'AppControlState.error(message: $message)';
  @override
  bool operator ==(Object other) => identical(this, other) || (other.runtimeType == runtimeType && other is _$ErrorImpl && (identical(other.message, message) || other.message == message));
  @override
  int get hashCode => Object.hash(runtimeType, message);
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  _$$ErrorImplCopyWith<_$ErrorImpl> get copyWith => __$$ErrorImplCopyWithImpl<_$ErrorImpl>(this, _$identity);
}

abstract class _Error implements AppControlState {
  const factory _Error({required final String message}) = _$ErrorImpl;
  String get message;
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ErrorImplCopyWith<_$ErrorImpl> get copyWith => throw _privateConstructorUsedError;
}
