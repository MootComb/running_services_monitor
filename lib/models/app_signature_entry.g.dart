// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_signature_entry.dart';

_$AppSignatureEntryImpl _$$AppSignatureEntryImplFromJson(Map<String, dynamic> json) => _$AppSignatureEntryImpl(
  packageName: json['packageName'] as String,
  signature: json['signature'] as String,
  firstSeen: DateTime.parse(json['firstSeen'] as String),
  lastChanged: json['lastChanged'] == null ? null : DateTime.parse(json['lastChanged'] as String),
);

Map<String, dynamic> _$$AppSignatureEntryImplToJson(_$AppSignatureEntryImpl instance) => <String, dynamic>{
  'packageName': instance.packageName,
  'signature': instance.signature,
  'firstSeen': instance.firstSeen.toIso8601String(),
  'lastChanged': instance.lastChanged?.toIso8601String(),
};
