// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_settings.dart';

_$AppSettingsImpl _$$AppSettingsImplFromJson(Map<String, dynamic> json) => _$AppSettingsImpl(
  autoRefreshInterval: json['autoRefreshInterval'] == null ? const Duration(seconds: 3) : Duration(microseconds: (json['autoRefreshInterval'] as num).toInt()),
  autoRefreshEnabled: json['autoRefreshEnabled'] as bool? ?? false,
  appControlMode: $enumDecode(_$AppControlModeEnumMap, json['appControlMode'], unknownValue: AppControlMode.tab),
  showProcessTree: json['showProcessTree'] as bool? ?? true,
  showWakelocks: json['showWakelocks'] as bool? ?? true,
  showJobs: json['showJobs'] as bool? ?? true,
  showPersistence: json['showPersistence'] as bool? ?? true,
  showSecurity: json['showSecurity'] as bool? ?? true,
  showNetwork: json['showNetwork'] as bool? ?? true,
  showTimeline: json['showTimeline'] as bool? ?? true,
  showConfirmations: json['showConfirmations'] as bool? ?? true,
  showSnackBars: json['showSnackBars'] as bool? ?? true,
  showDeviceMemory: json['showDeviceMemory'] as bool? ?? true,
  alwaysShowFiltered: json['alwaysShowFiltered'] as bool? ?? true,
  autokillMode: $enumDecode(_$AutokillModeEnumMap, json['autokillMode'], unknownValue: AutokillMode.blacklist),
  toolbarActions: (json['toolbarActions'] as List<dynamic>?)?.map((e) => e as String).toList() ?? const ['search', 'refresh', 'autokill', 'filter', 'monitor', 'settings'],
  toolbarHidden: (json['toolbarHidden'] as List<dynamic>?)?.map((e) => e as String).toList() ?? const [],
  periodicAutokillEnabled: json['periodicAutokillEnabled'] as bool? ?? false,
  periodicAutokillInterval: Duration(milliseconds: (json['periodicAutokillInterval'] as num?)?.toInt() ?? 60000),
);

Map<String, dynamic> _$$AppSettingsImplToJson(_$AppSettingsImpl instance) => <String, dynamic>{
  'autoRefreshInterval': instance.autoRefreshInterval.inMicroseconds,
  'autoRefreshEnabled': instance.autoRefreshEnabled,
  'appControlMode': _$AppControlModeEnumMap[instance.appControlMode]!,
  'showProcessTree': instance.showProcessTree,
  'showWakelocks': instance.showWakelocks,
  'showJobs': instance.showJobs,
  'showPersistence': instance.showPersistence,
  'showSecurity': instance.showSecurity,
  'showNetwork': instance.showNetwork,
  'showTimeline': instance.showTimeline,
  'showConfirmations': instance.showConfirmations,
  'showSnackBars': instance.showSnackBars,
  'showDeviceMemory': instance.showDeviceMemory,
  'alwaysShowFiltered': instance.alwaysShowFiltered,
  'autokillMode': _$AutokillModeEnumMap[instance.autokillMode]!,
  'toolbarActions': instance.toolbarActions,
  'toolbarHidden': instance.toolbarHidden,
  'periodicAutokillEnabled': instance.periodicAutokillEnabled,
  'periodicAutokillInterval': instance.periodicAutokillInterval.inMilliseconds,
};

const _$AppControlModeEnumMap = {
  AppControlMode.off: 'off',
  AppControlMode.top: 'top',
  AppControlMode.tab: 'tab',
};

const _$AutokillModeEnumMap = {
  AutokillMode.blacklist: 'blacklist',
  AutokillMode.allExceptWhitelist: 'allExceptWhitelist',
};
