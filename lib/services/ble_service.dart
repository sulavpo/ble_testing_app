import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter_reactive_ble/flutter_reactive_ble.dart';
import '../data/models/ble_device_model.dart';
import '../data/models/ble_service_model.dart';
import '../data/models/ble_log_model.dart';
import '../core/constants/ble_constants.dart';

class BleService {
  final FlutterReactiveBle _ble = FlutterReactiveBle();

  final _devicesController = StreamController<BleDeviceModel>.broadcast();
  final _connectionController = StreamController<DeviceConnectionStatus>.broadcast();
  final _logController = StreamController<BleLogModel>.broadcast();

  StreamSubscription<DiscoveredDevice>? _scanSubscription;
  StreamSubscription<ConnectionStateUpdate>? _connectionSubscription;
  final Map<String, StreamSubscription<List<int>>> _notificationSubscriptions = {};

  // Keyed by deviceId → (charUuid.toLowerCase() → Characteristic).
  // Populated in discoverServices(); cleared on disconnect so stale
  // (invalidated) Characteristic objects are never reused.
  final Map<String, Map<String, Characteristic>> _charCache = {};

  Stream<BleDeviceModel> get deviceStream => _devicesController.stream;
  Stream<DeviceConnectionStatus> get connectionStream => _connectionController.stream;
  Stream<BleLogModel> get logStream => _logController.stream;
  Stream<BleStatus> get statusStream => _ble.statusStream;

  String? _connectedDeviceId;

  void startScan() {
    _scanSubscription?.cancel();
    _addLog(BleLogOperation.scanStarted, 'Scan started');

    _scanSubscription = _ble.scanForDevices(
      withServices: [],
      scanMode: ScanMode.lowLatency,
    ).listen(
      (device) {
        final model = BleDeviceModel(
          id: device.id,
          name: device.name,
          rssi: device.rssi,
          serviceUuids: device.serviceUuids.map((u) => u.toString()).toList(),
          lastSeen: DateTime.now(),
        );
        _devicesController.add(model);
      },
      onError: (e) => _addLog(BleLogOperation.error, 'Scan error: $e'),
    );
  }

  void stopScan() {
    _scanSubscription?.cancel();
    _scanSubscription = null;
    _addLog(BleLogOperation.scanStopped, 'Scan stopped');
  }

  Future<void> connectToDevice(String deviceId) async {
    _connectedDeviceId = deviceId;
    _connectionController.add(DeviceConnectionStatus.connecting);

    _connectionSubscription?.cancel();
    _connectionSubscription = _ble.connectToDevice(
      id: deviceId,
      connectionTimeout: const Duration(seconds: BleConstants.connectionTimeoutSeconds),
    ).listen(
      (update) {
        switch (update.connectionState) {
          case DeviceConnectionState.connected:
            _connectionController.add(DeviceConnectionStatus.connected);
            _addLog(BleLogOperation.deviceConnected, 'Connected to $deviceId', deviceId: deviceId);
            debugPrint('[BLE] Connected to $deviceId — requesting high performance + MTU 512');
            _ble.requestConnectionPriority(
              deviceId: deviceId,
              priority: ConnectionPriority.highPerformance,
            ).then((_) {
              debugPrint('[BLE] Connection priority: highPerformance');
            }).catchError((e) {
              debugPrint('[BLE] Connection priority request failed: $e');
            });
            _ble.requestMtu(deviceId: deviceId, mtu: 512).then((negotiated) {
              debugPrint('[BLE] MTU negotiated: $negotiated bytes');
              _addLog(BleLogOperation.deviceConnected, 'MTU negotiated: $negotiated bytes', deviceId: deviceId);
            }).catchError((e) {
              debugPrint('[BLE] MTU request failed: $e');
            });
          case DeviceConnectionState.connecting:
            _connectionController.add(DeviceConnectionStatus.connecting);
          case DeviceConnectionState.disconnecting:
            _connectionController.add(DeviceConnectionStatus.disconnecting);
          case DeviceConnectionState.disconnected:
            // Invalidate the char cache so stale Characteristic objects are
            // never used after a reconnect.
            _charCache.remove(deviceId);
            _connectionController.add(DeviceConnectionStatus.disconnected);
            _addLog(BleLogOperation.deviceDisconnected, 'Disconnected from $deviceId', deviceId: deviceId);
        }
      },
      onError: (e) {
        _connectionController.add(DeviceConnectionStatus.error);
        _addLog(BleLogOperation.connectionFailed, 'Connection failed: $e', deviceId: deviceId);
      },
    );
  }

  void disconnect() {
    _charCache.remove(_connectedDeviceId);
    _connectionSubscription?.cancel();
    _connectionSubscription = null;
    for (final sub in _notificationSubscriptions.values) {
      sub.cancel();
    }
    _notificationSubscriptions.clear();
    _connectedDeviceId = null;
    _connectionController.add(DeviceConnectionStatus.disconnected);
  }

  Future<List<BleServiceModel>> discoverServices(String deviceId) async {
    try {
      await _ble.discoverAllServices(deviceId);
      final services = await _ble.getDiscoveredServices(deviceId);
      _addLog(BleLogOperation.servicesDiscovered, '${services.length} services found', deviceId: deviceId);

      // Build a flat char-UUID → Characteristic map for this connection.
      // Using the library's own Characteristic objects means .write()/.read()
      // will use the correct instanceId without going through resolveSingle().
      final charMap = <String, Characteristic>{};
      for (final svc in services) {
        for (final chr in svc.characteristics) {
          charMap[chr.id.toString().toLowerCase()] = chr;
        }
      }
      _charCache[deviceId] = charMap;

      // Print all services/characteristics so we can identify OTA notify UUID.
      for (final svc in services) {
        debugPrint('[BLE] Service: ${svc.id}');
        for (final chr in svc.characteristics) {
          debugPrint('[BLE]   Char: ${chr.id}'
              ' R:${chr.isReadable}'
              ' W:${chr.isWritableWithResponse}'
              ' Wn:${chr.isWritableWithoutResponse}'
              ' N:${chr.isNotifiable}'
              ' I:${chr.isIndicatable}');
        }
      }

      return services.map((service) {
        final characteristics = service.characteristics.map((char) {
          return BleCharacteristicModel(
            uuid: char.id.toString(),
            serviceUuid: service.id.toString(),
            canRead: char.isReadable,
            canWrite: char.isWritableWithResponse,
            canWriteWithoutResponse: char.isWritableWithoutResponse,
            canNotify: char.isNotifiable,
            canIndicate: char.isIndicatable,
          );
        }).toList();

        return BleServiceModel(
          uuid: service.id.toString(),
          isPrimary: true,
          characteristics: characteristics,
        );
      }).toList();
    } catch (e) {
      _addLog(BleLogOperation.error, 'Service discovery failed: $e', deviceId: deviceId);
      rethrow;
    }
  }

  Characteristic? _lookupChar(String deviceId, String charUuid) {
    return _charCache[deviceId]?[charUuid.toLowerCase()];
  }

  Future<List<int>> readCharacteristic(String deviceId, String serviceUuid, String charUuid) async {
    try {
      final chr = _lookupChar(deviceId, charUuid);
      if (chr == null) throw Exception('Characteristic not in cache: $charUuid — call discoverServices first');
      final value = await chr.read();
      _addLog(BleLogOperation.characteristicRead, 'Read $charUuid: ${value.length} bytes', deviceId: deviceId);
      return value;
    } catch (e) {
      _addLog(BleLogOperation.error, 'Read failed: $e', deviceId: deviceId);
      rethrow;
    }
  }

  Future<void> writeCharacteristic(
    String deviceId,
    String serviceUuid,
    String charUuid,
    List<int> value, {
    bool withResponse = true,
  }) async {
    try {
      final chr = _lookupChar(deviceId, charUuid);
      if (chr == null) throw Exception('Characteristic not in cache: $charUuid — call discoverServices first');
      await chr.write(value, withResponse: withResponse);
      _addLog(BleLogOperation.characteristicWritten, 'Written $charUuid: ${value.length} bytes', deviceId: deviceId);
    } catch (e) {
      _addLog(BleLogOperation.error, 'Write failed: $e', deviceId: deviceId);
      rethrow;
    }
  }

  Stream<List<int>> subscribeToCharacteristic(String deviceId, String serviceUuid, String charUuid) {
    // Always use QualifiedCharacteristic with the library's subscribe API.
    // Calling chr.subscribe() on a cached Characteristic object can cause
    // flutter_reactive_ble to immediately disable notifications on Android.
    final qc = QualifiedCharacteristic(
      characteristicId: Uuid.parse(charUuid),
      serviceId: Uuid.parse(serviceUuid),
      deviceId: deviceId,
    );
    _addLog(BleLogOperation.notificationReceived, 'Subscribed to $charUuid', deviceId: deviceId);
    return _ble.subscribeToCharacteristic(qc);
  }

  // OTA write with response (for all commands except CHUNK_TX).
  Future<void> otaWrite(String deviceId, String serviceUuid, String charUuid, List<int> chunk) async {
    final qc = QualifiedCharacteristic(
      characteristicId: Uuid.parse(charUuid),
      serviceId: Uuid.parse(serviceUuid),
      deviceId: deviceId,
    );
    await _ble.writeCharacteristicWithResponse(qc, value: chunk);
  }

  // OTA write without response (for CHUNK_TX — high-throughput path).
  Future<void> otaWriteNoRsp(String deviceId, String serviceUuid, String charUuid, List<int> chunk) async {
    final qc = QualifiedCharacteristic(
      characteristicId: Uuid.parse(charUuid),
      serviceId: Uuid.parse(serviceUuid),
      deviceId: deviceId,
    );
    await _ble.writeCharacteristicWithoutResponse(qc, value: chunk);
  }

  void _addLog(BleLogOperation operation, String result, {String? deviceId}) {
    _logController.add(BleLogModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      timestamp: DateTime.now(),
      operation: operation,
      result: result,
      deviceId: deviceId,
    ));
  }

  void dispose() {
    stopScan();
    disconnect();
    _devicesController.close();
    _connectionController.close();
    _logController.close();
  }
}
