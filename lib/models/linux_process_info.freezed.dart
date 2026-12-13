// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'linux_process_info.dart';

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError('It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.');

mixin _$LinuxProcessInfo {
  int get pid => throw _privateConstructorUsedError;
  int get ppid => throw _privateConstructorUsedError;
  int get uid => throw _privateConstructorUsedError;
  String get user => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String? get state => throw _privateConstructorUsedError;
  String? get cmdline => throw _privateConstructorUsedError;
  String? get exePath => throw _privateConstructorUsedError;
  int? get oomScoreAdj => throw _privateConstructorUsedError;
  int? get startTimeTicks => throw _privateConstructorUsedError;
  bool get isSuspicious => throw _privateConstructorUsedError;
  String? get suspiciousReason => throw _privateConstructorUsedError;
  List<DateTime> get restartHistory => throw _privateConstructorUsedError;
  int get networkConnectionCount => throw _privateConstructorUsedError;
  _$$LinuxProcessInfoImplCopyWith<_$LinuxProcessInfoImpl> get copyWith => throw _privateConstructorUsedError;
}

abstract class $LinuxProcessInfoCopyWith<$Res> {
  factory $LinuxProcessInfoCopyWith(LinuxProcessInfo value, $Res Function(LinuxProcessInfo) then) = _$LinuxProcessInfoCopyWithImpl<$Res, LinuxProcessInfo>;
  @useResult
  $Res call({
    int pid,
    int ppid,
    int uid,
    String user,
    String name,
    String? state,
    String? cmdline,
    String? exePath,
    int? oomScoreAdj,
    int? startTimeTicks,
    bool isSuspicious,
    String? suspiciousReason,
    List<DateTime> restartHistory,
    int networkConnectionCount,
  });
}

class _$LinuxProcessInfoCopyWithImpl<$Res, $Val extends LinuxProcessInfo> implements $LinuxProcessInfoCopyWith<$Res> {
  _$LinuxProcessInfoCopyWithImpl(this._value, this._then);
  final $Val _value;
  final $Res Function($Val) _then;
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? pid = null,
    Object? ppid = null,
    Object? uid = null,
    Object? user = null,
    Object? name = null,
    Object? state = freezed,
    Object? cmdline = freezed,
    Object? exePath = freezed,
    Object? oomScoreAdj = freezed,
    Object? startTimeTicks = freezed,
    Object? isSuspicious = null,
    Object? suspiciousReason = freezed,
    Object? restartHistory = null,
    Object? networkConnectionCount = null,
  }) {
    return _then(_value.copyWith(
      pid: null == pid ? _value.pid : pid as int,
      ppid: null == ppid ? _value.ppid : ppid as int,
      uid: null == uid ? _value.uid : uid as int,
      user: null == user ? _value.user : user as String,
      name: null == name ? _value.name : name as String,
      state: freezed == state ? _value.state : state as String?,
      cmdline: freezed == cmdline ? _value.cmdline : cmdline as String?,
      exePath: freezed == exePath ? _value.exePath : exePath as String?,
      oomScoreAdj: freezed == oomScoreAdj ? _value.oomScoreAdj : oomScoreAdj as int?,
      startTimeTicks: freezed == startTimeTicks ? _value.startTimeTicks : startTimeTicks as int?,
      isSuspicious: null == isSuspicious ? _value.isSuspicious : isSuspicious as bool,
      suspiciousReason: freezed == suspiciousReason ? _value.suspiciousReason : suspiciousReason as String?,
      restartHistory: null == restartHistory ? _value.restartHistory : restartHistory as List<DateTime>,
      networkConnectionCount: null == networkConnectionCount ? _value.networkConnectionCount : networkConnectionCount as int,
    ) as $Val);
  }
}

abstract class _$$LinuxProcessInfoImplCopyWith<$Res> implements $LinuxProcessInfoCopyWith<$Res> {
  factory _$$LinuxProcessInfoImplCopyWith(_$LinuxProcessInfoImpl value, $Res Function(_$LinuxProcessInfoImpl) then) = __$$LinuxProcessInfoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int pid,
    int ppid,
    int uid,
    String user,
    String name,
    String? state,
    String? cmdline,
    String? exePath,
    int? oomScoreAdj,
    int? startTimeTicks,
    bool isSuspicious,
    String? suspiciousReason,
    List<DateTime> restartHistory,
    int networkConnectionCount,
  });
}

class __$$LinuxProcessInfoImplCopyWithImpl<$Res> extends _$LinuxProcessInfoCopyWithImpl<$Res, _$LinuxProcessInfoImpl> implements _$$LinuxProcessInfoImplCopyWith<$Res> {
  __$$LinuxProcessInfoImplCopyWithImpl(_$LinuxProcessInfoImpl _value, $Res Function(_$LinuxProcessInfoImpl) _then) : super(_value, _then);
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? pid = null,
    Object? ppid = null,
    Object? uid = null,
    Object? user = null,
    Object? name = null,
    Object? state = freezed,
    Object? cmdline = freezed,
    Object? exePath = freezed,
    Object? oomScoreAdj = freezed,
    Object? startTimeTicks = freezed,
    Object? isSuspicious = null,
    Object? suspiciousReason = freezed,
    Object? restartHistory = null,
    Object? networkConnectionCount = null,
  }) {
    return _then(_$LinuxProcessInfoImpl(
      pid: null == pid ? _value.pid : pid as int,
      ppid: null == ppid ? _value.ppid : ppid as int,
      uid: null == uid ? _value.uid : uid as int,
      user: null == user ? _value.user : user as String,
      name: null == name ? _value.name : name as String,
      state: freezed == state ? _value.state : state as String?,
      cmdline: freezed == cmdline ? _value.cmdline : cmdline as String?,
      exePath: freezed == exePath ? _value.exePath : exePath as String?,
      oomScoreAdj: freezed == oomScoreAdj ? _value.oomScoreAdj : oomScoreAdj as int?,
      startTimeTicks: freezed == startTimeTicks ? _value.startTimeTicks : startTimeTicks as int?,
      isSuspicious: null == isSuspicious ? _value.isSuspicious : isSuspicious as bool,
      suspiciousReason: freezed == suspiciousReason ? _value.suspiciousReason : suspiciousReason as String?,
      restartHistory: null == restartHistory ? _value.restartHistory : restartHistory as List<DateTime>,
      networkConnectionCount: null == networkConnectionCount ? _value.networkConnectionCount : networkConnectionCount as int,
    ));
  }
}

class _$LinuxProcessInfoImpl extends _LinuxProcessInfo {
  const _$LinuxProcessInfoImpl({
    required this.pid,
    required this.ppid,
    required this.uid,
    required this.user,
    required this.name,
    this.state,
    this.cmdline,
    this.exePath,
    this.oomScoreAdj,
    this.startTimeTicks,
    this.isSuspicious = false,
    this.suspiciousReason,
    final List<DateTime> restartHistory = const [],
    this.networkConnectionCount = 0,
  }) : _restartHistory = restartHistory, super._();

  @override
  final int pid;
  @override
  final int ppid;
  @override
  final int uid;
  @override
  final String user;
  @override
  final String name;
  @override
  final String? state;
  @override
  final String? cmdline;
  @override
  final String? exePath;
  @override
  final int? oomScoreAdj;
  @override
  final int? startTimeTicks;
  @override
  @JsonKey()
  final bool isSuspicious;
  @override
  final String? suspiciousReason;
  final List<DateTime> _restartHistory;
  @override
  @JsonKey()
  List<DateTime> get restartHistory {
    if (_restartHistory is EqualUnmodifiableListView) return _restartHistory;
    return EqualUnmodifiableListView(_restartHistory);
  }

  @override
  @JsonKey()
  final int networkConnectionCount;

  @override
  String toString() {
    return 'LinuxProcessInfo(pid: $pid, ppid: $ppid, uid: $uid, user: $user, name: $name, state: $state, cmdline: $cmdline, exePath: $exePath, oomScoreAdj: $oomScoreAdj, startTimeTicks: $startTimeTicks, isSuspicious: $isSuspicious, suspiciousReason: $suspiciousReason, restartHistory: $restartHistory, networkConnectionCount: $networkConnectionCount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LinuxProcessInfoImpl &&
            (identical(other.pid, pid) || other.pid == pid) &&
            (identical(other.ppid, ppid) || other.ppid == ppid) &&
            (identical(other.uid, uid) || other.uid == uid) &&
            (identical(other.user, user) || other.user == user) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.state, state) || other.state == state) &&
            (identical(other.cmdline, cmdline) || other.cmdline == cmdline) &&
            (identical(other.exePath, exePath) || other.exePath == exePath) &&
            (identical(other.oomScoreAdj, oomScoreAdj) || other.oomScoreAdj == oomScoreAdj) &&
            (identical(other.startTimeTicks, startTimeTicks) || other.startTimeTicks == startTimeTicks) &&
            (identical(other.isSuspicious, isSuspicious) || other.isSuspicious == isSuspicious) &&
            (identical(other.suspiciousReason, suspiciousReason) || other.suspiciousReason == suspiciousReason) &&
            const DeepCollectionEquality().equals(other._restartHistory, _restartHistory) &&
            (identical(other.networkConnectionCount, networkConnectionCount) || other.networkConnectionCount == networkConnectionCount));
  }

  @override
  int get hashCode => Object.hash(runtimeType, pid, ppid, uid, user, name, state, cmdline, exePath, oomScoreAdj, startTimeTicks, isSuspicious, suspiciousReason, const DeepCollectionEquality().hash(_restartHistory), networkConnectionCount);

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  _$$LinuxProcessInfoImplCopyWith<_$LinuxProcessInfoImpl> get copyWith => __$$LinuxProcessInfoImplCopyWithImpl<_$LinuxProcessInfoImpl>(this, _$identity);
}

abstract class _LinuxProcessInfo extends LinuxProcessInfo {
  const factory _LinuxProcessInfo({
    required final int pid,
    required final int ppid,
    required final int uid,
    required final String user,
    required final String name,
    final String? state,
    final String? cmdline,
    final String? exePath,
    final int? oomScoreAdj,
    final int? startTimeTicks,
    final bool isSuspicious,
    final String? suspiciousReason,
    final List<DateTime> restartHistory,
    final int networkConnectionCount,
  }) = _$LinuxProcessInfoImpl;

  const _LinuxProcessInfo._() : super._();
}
