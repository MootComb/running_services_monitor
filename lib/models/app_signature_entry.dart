import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_signature_entry.freezed.dart';
part 'app_signature_entry.g.dart';

@freezed
abstract class AppSignatureEntry with _$AppSignatureEntry {
  const factory AppSignatureEntry({
    required String packageName,
    required String signature,
    required DateTime firstSeen,
    DateTime? lastChanged,
  }) = _AppSignatureEntry;

  factory AppSignatureEntry.fromJson(Map<String, dynamic> json) => _$AppSignatureEntryFromJson(json);
}
