import 'package:flutter/services.dart';

class PlatformChannelService {
  static const MethodChannel _channel = MethodChannel('crowdsignal/native');

  static Future<Map<String, dynamic>> getIosPassiveMetrics() async {
    final result = await _channel.invokeMethod<Map>('getPassiveMetrics');

    return Map<String, dynamic>.from(result ?? {});
  }
}
