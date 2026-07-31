import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter_reactive_ble/flutter_reactive_ble.dart';
import '../data/models/ble_device_model.dart';
import '../data/models/ble_service_model.dart';
import '../data/models/ble_log_model.dart';
import '../core/constants/ble_constants.dart';

/// Carries both device identity and its new connection status.
class DeviceConnectionUpdate {
  final String deviceId;
  final DeviceConnectionStatus status;
  const DeviceConnectionUpdate(this.deviceId, this.status);
}

class BleService {
  final FlutterReactiveBle _ble = FlutterReactiveBle();

  final _devicesController = StreamController<BleDeviceModel>.broadcast();
  // Now emits DeviceConnectionUpdate so callers know which device changed.
  final _connectionController = StreamController<DeviceConnectionUpdate>.broadcast();
  final _logController = StreamController<BleLogModel>.broadcast();

  StreamSubscription<DiscoveredDevice>? _scanSubscription;

  // One subscription per connected device (supports up to 4 concurrent).
  final Map<String, StreamSubscription<ConnectionStateUpdate>> _connectionSubscriptions = {};
  final Map<String, StreamSubscription<List<int>>> _notificationSubscriptions = {};

  // Keyed by deviceId → (charUuid.toLowerCase() → Characteristic).
  final Map<String, Map<String, Characteristic>> _charCache = {};

  Stream<BleDeviceModel> get deviceStream => _devicesController.stream;
  Stream<DeviceConnectionUpdate> get connectionStream => _connectionController.stream;
  Stream<BleLogModel> get logStream => _logController.stream;
  Stream<BleStatus> get statusStream => _ble.statusStream;

  Set<String> get connectedDeviceIds => Set.unmodifiable(_connectionSubscriptions.keys);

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
    // Cancel any stale subscription; cancelling triggers platform disconnectDevice internally.
    final existing = _connectionSubscriptions.remove(deviceId);
    if (existing != null) {
      await existing.cancel();
      // Give Android GATT stack time to clean up the old connection slot.
      await Future.delayed(const Duration(milliseconds: 500));
    }

    _connectionController.add(DeviceConnectionUpdate(deviceId, DeviceConnectionStatus.connecting));

    _connectionSubscriptions[deviceId] = _ble.connectToDevice(
      id: deviceId,
      connectionTimeout: const Duration(seconds: BleConstants.connectionTimeoutSeconds),
    ).listen(
      (update) {
        switch (update.connectionState) {
          case DeviceConnectionState.connected:
            _connectionController.add(DeviceConnectionUpdate(deviceId, DeviceConnectionStatus.connected));
            _addLog(BleLogOperation.deviceConnected, 'Connected to $deviceId', deviceId: deviceId);
            debugPrint('[BLE] Connected to $deviceId — requesting high performance + MTU 512');
            _ble.requestConnectionPriority(
              deviceId: deviceId,
              priority: ConnectionPriority.highPerformance,
            ).then((_) {
              debugPrint('[BLE] $deviceId priority: highPerformance');
            }).catchError((e) {
              debugPrint('[BLE] $deviceId priority failed: $e');
            });
            _ble.requestMtu(deviceId: deviceId, mtu: 512).then((negotiated) {
              debugPrint('[BLE] $deviceId MTU: $negotiated');
              _addLog(BleLogOperation.deviceConnected, 'MTU negotiated: $negotiated bytes', deviceId: deviceId);
            }).catchError((e) {
              debugPrint('[BLE] $deviceId MTU failed: $e');
            });
          case DeviceConnectionState.connecting:
            _connectionController.add(DeviceConnectionUpdate(deviceId, DeviceConnectionStatus.connecting));
          case DeviceConnectionState.disconnecting:
            _connectionController.add(DeviceConnectionUpdate(deviceId, DeviceConnectionStatus.disconnecting));
          case DeviceConnectionState.disconnected:
            _charCache.remove(deviceId);
            _connectionSubscriptions.remove(deviceId);
            debugPrint('[BLE] $deviceId DISCONNECTED — failure: ${update.failure}');
            _connectionController.add(DeviceConnectionUpdate(deviceId, DeviceConnectionStatus.disconnected));
            _addLog(BleLogOperation.deviceDisconnected, 'Disconnected from $deviceId', deviceId: deviceId);
        }
      },
      onError: (e) {
        _charCache.remove(deviceId);
        _connectionSubscriptions.remove(deviceId);
        _connectionController.add(DeviceConnectionUpdate(deviceId, DeviceConnectionStatus.error));
        _addLog(BleLogOperation.connectionFailed, 'Connection failed: $e', deviceId: deviceId);
      },
    );
  }

  Future<void> setConnectionPriority(String deviceId, ConnectionPriority priority) async {
    try {
      await _ble.requestConnectionPriority(deviceId: deviceId, priority: priority);
      debugPrint('[BLE] $deviceId priority set to $priority');
    } catch (e) {
      debugPrint('[BLE] $deviceId priority change failed: $e');
    }
  }

  Future<void> disconnectDevice(String deviceId) async {
    _charCache.remove(deviceId);
    await _connectionSubscriptions[deviceId]?.cancel();
    _connectionSubscriptions.remove(deviceId);
    _notificationSubscriptions[deviceId]?.cancel();
    _notificationSubscriptions.remove(deviceId);
    _connectionController.add(DeviceConnectionUpdate(deviceId, DeviceConnectionStatus.disconnected));
  }

  Future<void> disconnectAll() async {
    final ids = List<String>.from(_connectionSubscriptions.keys);
    for (final id in ids) {
      await disconnectDevice(id);
    }
  }

  // Legacy single-device disconnect — kept for compatibility with DeviceBloc.
  void disconnect() {
    disconnectAll();
  }

  Future<List<BleServiceModel>> discoverServices(String deviceId) async {
    try {
      await _ble.discoverAllServices(deviceId);
      final services = await _ble.getDiscoveredServices(deviceId);
      _addLog(BleLogOperation.servicesDiscovered, '${services.length} services found', deviceId: deviceId);

      final charMap = <String, Characteristic>{};
      for (final svc in services) {
        for (final chr in svc.characteristics) {
          charMap[chr.id.toString().toLowerCase()] = chr;
        }
      }
      _charCache[deviceId] = charMap;

      for (final svc in services) {
        debugPrint('[BLE] $deviceId Service: ${svc.id}');
        for (final chr in svc.characteristics) {
          debugPrint('[BLE] $deviceId   Char: ${chr.id}'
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
      if (chr == null) throw Exception('Characteristic not in cache: $charUuid');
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
      if (chr == null) throw Exception('Characteristic not in cache: $charUuid');
      await chr.write(value, withResponse: withResponse);
      _addLog(BleLogOperation.characteristicWritten, 'Written $charUuid: ${value.length} bytes', deviceId: deviceId);
    } catch (e) {
      _addLog(BleLogOperation.error, 'Write failed: $e', deviceId: deviceId);
      rethrow;
    }
  }

  Stream<List<int>> subscribeToCharacteristic(String deviceId, String serviceUuid, String charUuid) {
    final qc = QualifiedCharacteristic(
      characteristicId: Uuid.parse(charUuid),
      serviceId: Uuid.parse(serviceUuid),
      deviceId: deviceId,
    );
    _addLog(BleLogOperation.notificationReceived, 'Subscribed to $charUuid', deviceId: deviceId);
    return _ble.subscribeToCharacteristic(qc);
  }

  Future<void> otaWrite(String deviceId, String serviceUuid, String charUuid, List<int> chunk) async {
    final qc = QualifiedCharacteristic(
      characteristicId: Uuid.parse(charUuid),
      serviceId: Uuid.parse(serviceUuid),
      deviceId: deviceId,
    );
    await _ble.writeCharacteristicWithResponse(qc, value: chunk);
  }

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
    disconnectAll();
    _devicesController.close();
    _connectionController.close();
    _logController.close();
  }
}
