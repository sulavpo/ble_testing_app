import 'package:flutter/services.dart';

/// Thin Dart wrapper around the per-device OTA MethodChannel.
/// Each instance owns one native channel + Android HandlerThread.
class OtaDeviceChannel {
  final String mac;
  final String serviceUuid;
  final String charUuid;

  late final MethodChannel _channel;
  static const _control = MethodChannel('ble_ota_control');

  OtaDeviceChannel({
    required this.mac,
    required this.serviceUuid,
    required this.charUuid,
  }) {
    _channel = MethodChannel('ble_ota/$mac');
  }

  /// Register + spin up the native HandlerThread for this device.
  static Future<void> register(String mac) async {
    await _control.invokeMethod('registerDevice', {'mac': mac});
  }

  /// Open a dedicated GATT connection just for OTA on this device.
  Future<void> connect() async {
    await _channel.invokeMethod('connect', {
      'service': serviceUuid,
      'char': charUuid,
    });
  }

  /// Write with response — blocks until the device ACKs on its own thread.
  Future<void> write(List<int> payload) async {
    await _channel.invokeMethod('write', {'payload': payload});
  }

  /// Write without response — fire and forget.
  Future<void> writeNoRsp(List<int> payload) async {
    await _channel.invokeMethod('writeNoRsp', {'payload': payload});
  }

  /// Send a complete OTA block natively — avoids per-chunk platform channel overhead.
  Future<void> writeBlock({
    required int blockIndex,
    required int chunkCount,
    required int chunkPayload,
    required List<int> blockData,
  }) async {
    await _channel.invokeMethod('writeBlock', {
      'blockIndex': blockIndex,
      'chunkCount': chunkCount,
      'chunkPayload': chunkPayload,
      'blockData': blockData,
    });
  }

  /// Read the characteristic — returns the raw bytes.
  Future<List<int>> read() async {
    final result = await _channel.invokeMethod<List<dynamic>>('read');
    // Use explicit map instead of .cast<int>() to avoid lazy CastError at element access.
    return result?.map((e) => e as int).toList() ?? [];
  }

  /// Close the GATT connection and tear down the native thread.
  /// Also removes this session from OtaPlugin so disposeAll() won't double-dispose it.
  Future<void> disconnect() async {
    await _channel.invokeMethod('disconnect');
  }

  /// Tear down all remaining sessions (safe to call after individual disconnects —
  /// native side removes sessions on disconnect so only un-disconnected ones are cleaned up).
  static Future<void> disposeAll() async {
    await _control.invokeMethod('disposeAll');
  }
}
