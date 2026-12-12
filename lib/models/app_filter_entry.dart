import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_filter_entry.freezed.dart';
part 'app_filter_entry.g.dart';

enum AppFilterMode { none, whitelist, blacklist }

@freezed
abstract class AppFilterEntry with _$AppFilterEntry {
  const factory AppFilterEntry({
    required String packageName,
    @Default(AppFilterMode.none) AppFilterMode mode,
    DateTime? addedAt,
  }) = _AppFilterEntry;

  factory AppFilterEntry.fromJson(Map<String, dynamic> json) => _$AppFilterEntryFromJson(json);
}
