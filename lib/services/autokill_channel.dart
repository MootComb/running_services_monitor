import 'package:flutter/services.dart';

class AutokillChannel {
  static const MethodChannel channel = MethodChannel('rsm/autokill');

  static Future<void> configurePeriodic(bool enabled, int intervalMinutes) async {
    await channel.invokeMethod('configurePeriodic', {'enabled': enabled, 'intervalMinutes': intervalMinutes});
  }
}
