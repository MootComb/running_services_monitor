import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:running_services_monitor/core/app_styles.dart';
import 'package:running_services_monitor/core/dependency_injection/dependency_injection.dart';
import 'package:running_services_monitor/core/extensions.dart';
import 'package:running_services_monitor/services/shizuku_service.dart';

class DiagnosticsScreen extends StatefulWidget {
  const DiagnosticsScreen({super.key});

  @override
  State<DiagnosticsScreen> createState() => _DiagnosticsScreenState();
}

class _DiagnosticsScreenState extends State<DiagnosticsScreen> {
  final Map<String, String> _results = {};
  bool _running = false;

  static const _commands = <String, String>{
    'power': 'dumpsys power | head -100',
    'jobscheduler': 'dumpsys jobscheduler | head -100',
    'receivers': 'dumpsys package receivers 2>/dev/null | head -60',
    'services': 'dumpsys package services 2>/dev/null | head -60',
    'providers': 'dumpsys package providers 2>/dev/null | head -60',
    'tcp': 'cat /proc/net/tcp | head -5',
    'tcp6': 'cat /proc/net/tcp6 | head -5',
    'udp': 'cat /proc/net/udp | head -5',
    'selinux': '/system/bin/getenforce',
    'patch': '/system/bin/getprop ro.build.version.security_patch',
    'fingerprint': '/system/bin/getprop ro.build.fingerprint',
    'sdk': '/system/bin/getprop ro.build.version.sdk',
    'adb': '/system/bin/settings get global adb_enabled',
    'verifiedboot': '/system/bin/getprop ro.boot.verifiedbootstate',
    'ps': 'ps -A -o USER,PID,PPID,S,NAME | head -5',
    'cmdline': 'cat /proc/1/cmdline 2>/dev/null',
    'exe1': 'readlink /proc/1/exe 2>/dev/null',
    'oom1': 'cat /proc/1/oom_score_adj 2>/dev/null',
    'starttime1': 'cat /proc/1/stat | cut -d" " -f22',
    'pkg_uid': 'dumpsys package com.android.systemui | grep -E "userId=|pkgFlags" | head -5',
    'accessibility': '/system/bin/settings get secure enabled_accessibility_services',
    'deviceadmin': 'dumpsys device_policy | grep -E "admin=" | head -20',
    'vpn': 'dumpsys connectivity | grep -E "VPN" | head -10',
    'notif': 'dumpsys notification --noredact | grep -E "listeners" | head -5',
    'overlay': 'appops query-op SYSTEM_ALERT_WINDOW allow',
    'sig': 'dumpsys package com.android.systemui | grep -E "signatures=|versionName=" | head -3',
  };

  Future<void> _runAll() async {
    setState(() {
      _running = true;
      _results.clear();
    });
    final shizuku = getIt<ShizukuService>();
    for (final entry in _commands.entries) {
      try {
        final out = await shizuku.executeCommand(entry.value, logCommand: false) ?? '';
        if (mounted) setState(() => _results[entry.key] = out);
      } catch (e) {
        if (mounted) setState(() => _results[entry.key] = 'ERROR: $e');
      }
    }
    if (mounted) setState(() => _running = false);
  }

  Future<void> _copyAll() async {
    final buf = StringBuffer();
    for (final entry in _results.entries) {
      buf.writeln('=== ${entry.key} ===');
      buf.writeln(entry.value);
      buf.writeln();
    }
    await Clipboard.setData(ClipboardData(text: buf.toString()));
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(context.loc.copiedToClipboard)));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.loc.diagnostics, style: AppStyles.headlineStyle),
        actions: [
          IconButton(icon: const Icon(Icons.copy_all), onPressed: _results.isEmpty ? null : _copyAll),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: AppStyles.padding16,
            child: FilledButton.icon(
              onPressed: _running ? null : _runAll,
              icon: _running ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2)) : const Icon(Icons.play_arrow),
              label: Text(_running ? context.loc.loading : context.loc.diagnosticsRun),
            ),
          ),
          if (_results.isEmpty)
            Expanded(child: Center(child: Text(context.loc.diagnosticsHint)))
          else
            Expanded(
              child: ListView(
                padding: AppStyles.padding16,
                children: _results.entries.map((e) => Card(
                  child: ExpansionTile(
                    title: Text(e.key, style: AppStyles.titleStyle),
                    subtitle: Text('${e.value.length} chars', style: AppStyles.captionStyle),
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        width: double.infinity,
                        color: Colors.black12,
                        child: SelectableText(e.value, style: const TextStyle(fontFamily: 'monospace', fontSize: 11)),
                      ),
                    ],
                  ),
                )).toList(),
              ),
            ),
        ],
      ),
    );
  }
}
