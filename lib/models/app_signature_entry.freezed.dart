// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'app_signature_entry.dart';

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError('It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.');

mixin _$AppSignatureEntry {
  String get packageName => throw _privateConstructorUsedError;
  String get signature => throw _privateConstructorUsedError;
  DateTime get firstSeen => throw _privateConstructorUsedError;
  DateTime? get lastChanged => throw _privateConstructorUsedError;
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AppSignatureEntryImplCopyWith<_$AppSignatureEntryImpl> get copyWith => throw _privateConstructorUsedError;
}

abstract class $AppSignatureEntryCopyWith<$Res> {
  factory $AppSignatureEntryCopyWith(AppSignatureEntry value, $Res Function(AppSignatureEntry) then) = _$AppSignatureEntryCopyWithImpl<$Res, AppSignatureEntry>;
  @useResult
  $Res call({String packageName, String signature, DateTime firstSeen, DateTime? lastChanged});
}

class _$AppSignatureEntryCopyWithImpl<$Res, $Val extends AppSignatureEntry> implements $AppSignatureEntryCopyWith<$Res> {
  _$AppSignatureEntryCopyWithImpl(this._value, this._then);
  final $Val _value;
  final $Res Function($Val) _then;
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? packageName = null, Object? signature = null, Object? firstSeen = null, Object? lastChanged = freezed}) {
    return _then(_value.copyWith(
      packageName: null == packageName ? _value.packageName : packageName as String,
      signature: null == signature ? _value.signature : signature as String,
      firstSeen: null == firstSeen ? _value.firstSeen : firstSeen as DateTime,
      lastChanged: freezed == lastChanged ? _value.lastChanged : lastChanged as DateTime?,
    ) as $Val);
  }
}

abstract class _$$AppSignatureEntryImplCopyWith<$Res> implements $AppSignatureEntryCopyWith<$Res> {
  factory _$$AppSignatureEntryImplCopyWith(_$AppSignatureEntryImpl value, $Res Function(_$AppSignatureEntryImpl) then) = __$$AppSignatureEntryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String packageName, String signature, DateTime firstSeen, DateTime? lastChanged});
}

class __$$AppSignatureEntryImplCopyWithImpl<$Res> extends _$AppSignatureEntryCopyWithImpl<$Res, _$AppSignatureEntryImpl> implements _$$AppSignatureEntryImplCopyWith<$Res> {
  __$$AppSignatureEntryImplCopyWithImpl(_$AppSignatureEntryImpl _value, $Res Function(_$AppSignatureEntryImpl) _then) : super(_value, _then);
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? packageName = null, Object? signature = null, Object? firstSeen = null, Object? lastChanged = freezed}) {
    return _then(_$AppSignatureEntryImpl(
      packageName: null == packageName ? _value.packageName : packageName as String,
      signature: null == signature ? _value.signature : signature as String,
      firstSeen: null == firstSeen ? _value.firstSeen : firstSeen as DateTime,
      lastChanged: freezed == lastChanged ? _value.lastChanged : lastChanged as DateTime?,
    ));
  }
}

@JsonSerializable()
class _$AppSignatureEntryImpl implements _AppSignatureEntry {
  const _$AppSignatureEntryImpl({required this.packageName, required this.signature, required this.firstSeen, this.lastChanged});
  @override
  final String packageName;
  @override
  final String signature;
  @override
  final DateTime firstSeen;
  @override
  final DateTime? lastChanged;
  @override
  String toString() {
    return 'AppSignatureEntry(packageName: $packageName, signature: $signature, firstSeen: $firstSeen, lastChanged: $lastChanged)';
  }
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AppSignatureEntryImpl &&
            (identical(other.packageName, packageName) || other.packageName == packageName) &&
            (identical(other.signature, signature) || other.signature == signature) &&
            (identical(other.firstSeen, firstSeen) || other.firstSeen == firstSeen) &&
            (identical(other.lastChanged, lastChanged) || other.lastChanged == lastChanged));
  }
  @override
  int get hashCode => Object.hash(runtimeType, packageName, signature, firstSeen, lastChanged);
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  _$$AppSignatureEntryImplCopyWith<_$AppSignatureEntryImpl> get copyWith => __$$AppSignatureEntryImplCopyWithImpl<_$AppSignatureEntryImpl>(this, _$identity);
  @override
  Map<String, dynamic> toJson() {
    return _$$AppSignatureEntryImplToJson(this);
  }
}

abstract class _AppSignatureEntry implements AppSignatureEntry {
  const factory _AppSignatureEntry({required final String packageName, required final String signature, required final DateTime firstSeen, final DateTime? lastChanged}) = _$AppSignatureEntryImpl;
  const _AppSignatureEntry._() : super._();
}

Map<String, dynamic> _$AppSignatureEntryImplToJson(_$AppSignatureEntryImpl instance) => <String, dynamic>{
  'packageName': instance.packageName,
  'signature': instance.signature,
  'firstSeen': instance.firstSeen.toIso8601String(),
  'lastChanged': instance.lastChanged?.toIso8601String(),
};
