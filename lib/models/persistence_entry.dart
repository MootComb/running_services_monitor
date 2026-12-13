import 'package:freezed_annotation/freezed_annotation.dart';

part 'persistence_entry.freezed.dart';
part 'persistence_entry.g.dart';

enum PersistenceType {
  bootReceiver,
  service,
  job,
  alarm,
  accessibility,
  deviceAdmin,
  vpn,
  notificationListener,
  overlay,
  signature,
}

@freezed
abstract class PersistenceEntry with _$PersistenceEntry {
  const factory PersistenceEntry({
    required String packageName,
    required PersistenceType type,
    String? component,
    String? detail,
    String? signature,
  }) = _PersistenceEntry;

  factory PersistenceEntry.fromJson(Map<String, dynamic> json) => _$PersistenceEntryFromJson(json);
}
