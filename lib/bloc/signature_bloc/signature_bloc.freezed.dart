// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

part of 'signature_bloc.dart';

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError('It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.');

mixin _$SignatureEvent {}

abstract class $SignatureEventCopyWith<$Res> {
  factory $SignatureEventCopyWith(SignatureEvent value, $Res Function(SignatureEvent) then) = _$SignatureEventCopyWithImpl<$Res, SignatureEvent>;
}

class _$SignatureEventCopyWithImpl<$Res, $Val extends SignatureEvent> implements $SignatureEventCopyWith<$Res> {
  _$SignatureEventCopyWithImpl(this._value, this._then);
  final $Val _value;
  final $Res Function($Val) _then;
}

abstract class _$$ScanImplCopyWith<$Res> {
  factory _$$ScanImplCopyWith(_$ScanImpl value, $Res Function(_$ScanImpl) then) = __$$ScanImplCopyWithImpl<$Res>;
  @useResult
  $Res call({List<String> packages});
}

class __$$ScanImplCopyWithImpl<$Res> extends _$SignatureEventCopyWithImpl<$Res, _$ScanImpl> implements _$$ScanImplCopyWith<$Res> {
  __$$ScanImplCopyWithImpl(_$ScanImpl _value, $Res Function(_$ScanImpl) _then) : super(_value, _then);
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? packages = null}) {
    return _then(_$ScanImpl(packages: null == packages ? _value.packages : packages as List<String>));
  }
}

class _$ScanImpl implements _Scan {
  const _$ScanImpl({required final List<String> packages}) : _packages = packages;
  final List<String> _packages;
  @override
  List<String> get packages {
    if (_packages is EqualUnmodifiableListView) return _packages;
    return EqualUnmodifiableListView(_packages);
  }
  @override
  String toString() => 'SignatureEvent.scan(packages: $packages)';
  @override
  bool operator ==(Object other) => identical(this, other) || (other.runtimeType == runtimeType && other is _$ScanImpl && const DeepCollectionEquality().equals(other._packages, _packages));
  @override
  int get hashCode => Object.hash(runtimeType, const DeepCollectionEquality().hash(_packages));
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  _$$ScanImplCopyWith<_$ScanImpl> get copyWith => __$$ScanImplCopyWithImpl<_$ScanImpl>(this, _$identity);
}

abstract class _Scan implements SignatureEvent {
  const factory _Scan({required final List<String> packages}) = _$ScanImpl;
  List<String> get packages;
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ScanImplCopyWith<_$ScanImpl> get copyWith => throw _privateConstructorUsedError;
}

abstract class _$$ClearImplCopyWith<$Res> {
  factory _$$ClearImplCopyWith(_$ClearImpl value, $Res Function(_$ClearImpl) then) = __$$ClearImplCopyWithImpl<$Res>;
}

class __$$ClearImplCopyWithImpl<$Res> extends _$SignatureEventCopyWithImpl<$Res, _$ClearImpl> implements _$$ClearImplCopyWith<$Res> {
  __$$ClearImplCopyWithImpl(_$ClearImpl _value, $Res Function(_$ClearImpl) _then) : super(_value, _then);
}

class _$ClearImpl implements _Clear {
  const _$ClearImpl();
  @override
  String toString() => 'SignatureEvent.clear()';
  @override
  bool operator ==(Object other) => identical(this, other) || (other.runtimeType == runtimeType && other is _$ClearImpl);
  @override
  int get hashCode => runtimeType.hashCode;
}

abstract class _Clear implements SignatureEvent {
  const factory _Clear() = _$ClearImpl;
}

mixin _$SignatureState {
  Map<String, AppSignatureEntry> get entries => throw _privateConstructorUsedError;
  List<String> get changed => throw _privateConstructorUsedError;
  _$$SignatureStateImplCopyWith<_$SignatureStateImpl> get copyWith => throw _privateConstructorUsedError;
}

abstract class $SignatureStateCopyWith<$Res> {
  factory $SignatureStateCopyWith(SignatureState value, $Res Function(SignatureState) then) = _$SignatureStateCopyWithImpl<$Res, SignatureState>;
  @useResult
  $Res call({Map<String, AppSignatureEntry> entries, List<String> changed});
}

class _$SignatureStateCopyWithImpl<$Res, $Val extends SignatureState> implements $SignatureStateCopyWith<$Res> {
  _$SignatureStateCopyWithImpl(this._value, this._then);
  final $Val _value;
  final $Res Function($Val) _then;
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? entries = null, Object? changed = null}) {
    return _then(_value.copyWith(
      entries: null == entries ? _value.entries : entries as Map<String, AppSignatureEntry>,
      changed: null == changed ? _value.changed : changed as List<String>,
    ) as $Val);
  }
}

abstract class _$$SignatureStateImplCopyWith<$Res> implements $SignatureStateCopyWith<$Res> {
  factory _$$SignatureStateImplCopyWith(_$SignatureStateImpl value, $Res Function(_$SignatureStateImpl) then) = __$$SignatureStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({Map<String, AppSignatureEntry> entries, List<String> changed});
}

class __$$SignatureStateImplCopyWithImpl<$Res> extends _$SignatureStateCopyWithImpl<$Res, _$SignatureStateImpl> implements _$$SignatureStateImplCopyWith<$Res> {
  __$$SignatureStateImplCopyWithImpl(_$SignatureStateImpl _value, $Res Function(_$SignatureStateImpl) _then) : super(_value, _then);
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? entries = null, Object? changed = null}) {
    return _then(_$SignatureStateImpl(
      entries: null == entries ? _value.entries : entries as Map<String, AppSignatureEntry>,
      changed: null == changed ? _value.changed : changed as List<String>,
    ));
  }
}

@JsonSerializable()
class _$SignatureStateImpl implements _SignatureState {
  const _$SignatureStateImpl({final Map<String, AppSignatureEntry> entries = const {}, final List<String> changed = const []}) : _entries = entries, _changed = changed;
  final Map<String, AppSignatureEntry> _entries;
  @override
  @JsonKey()
  Map<String, AppSignatureEntry> get entries {
    if (_entries is EqualUnmodifiableMapView) return _entries;
    return EqualUnmodifiableMapView(_entries);
  }
  final List<String> _changed;
  @override
  @JsonKey()
  List<String> get changed {
    if (_changed is EqualUnmodifiableListView) return _changed;
    return EqualUnmodifiableListView(_changed);
  }
  @override
  String toString() => 'SignatureState(entries: $entries, changed: $changed)';
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other.runtimeType == runtimeType && other is _$SignatureStateImpl && const DeepCollectionEquality().equals(other._entries, _entries) && const DeepCollectionEquality().equals(other._changed, _changed));
  @override
  int get hashCode => Object.hash(runtimeType, const DeepCollectionEquality().hash(_entries), const DeepCollectionEquality().hash(_changed));
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  _$$SignatureStateImplCopyWith<_$SignatureStateImpl> get copyWith => __$$SignatureStateImplCopyWithImpl<_$SignatureStateImpl>(this, _$identity);
  @override
  Map<String, dynamic> toJson() => _$$SignatureStateImplToJson(this);
}

abstract class _SignatureState implements SignatureState {
  const factory _SignatureState({final Map<String, AppSignatureEntry> entries, final List<String> changed}) = _$SignatureStateImpl;
  const _SignatureState._() : super._();
}

Map<String, dynamic> _$SignatureStateImplToJson(_$SignatureStateImpl instance) => <String, dynamic>{
  'entries': instance.entries,
  'changed': instance.changed,
};
