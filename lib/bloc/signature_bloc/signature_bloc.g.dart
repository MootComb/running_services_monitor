// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'signature_bloc.dart';

_$SignatureStateImpl _$$SignatureStateImplFromJson(Map<String, dynamic> json) => _$SignatureStateImpl(
  entries: (json['entries'] as Map<String, dynamic>?)?.map((k, e) => MapEntry(k, AppSignatureEntry.fromJson(e as Map<String, dynamic>))) ?? const {},
  changed: (json['changed'] as List<dynamic>?)?.map((e) => e as String).toList() ?? const [],
);

Map<String, dynamic> _$$SignatureStateImplToJson(_$SignatureStateImpl instance) => <String, dynamic>{
  'entries': instance.entries,
  'changed': instance.changed,
};
