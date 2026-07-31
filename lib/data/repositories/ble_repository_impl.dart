import 'dart:async';
import 'package:flutter_reactive_ble/flutter_reactive_ble.dart';
import '../../services/ble_service.dart';
import '../../services/permission_service.dart';
import '../models/ble_device_model.dart';
import '../models/ble_service_model.dart';
import '../models/ble_log_model.dart';

class BleRepositoryImpl {
  final BleService _bleService;
  final PermissionService _permissionService;

  BleRepositoryImpl(this._bleService, this._permissionService);

  Stream<BleDeviceModel> get deviceStream => _bleService.deviceStream;
  Stream<DeviceConnectionUpdate> get connectionStream => _bleService.connectionStream;
  Stream<BleLogModel> get logStream => _bleService.logStream;

  Future<bool> requestPermissions() => _permissionService.requestBlePermissions();
  Future<bool> checkPermissions() => _permissionService.checkBlePermissions();
  Future<void> openSettings() => _permissionService.openSettings();

  void startScan() => _bleService.startScan();
  void stopScan() => _bleService.stopScan();

  Future<void> connectToDevice(String deviceId) => _bleService.connectToDevice(deviceId);
  void disconnect() => _bleService.disconnect();
  Future<void> disconnectDevice(String deviceId) => _bleService.disconnectDevice(deviceId);
  Future<void> disconnectAll() => _bleService.disconnectAll();

  Future<List<BleServiceModel>> discoverServices(String deviceId) =>
      _bleService.discoverServices(deviceId);

  Future<List<int>> readCharacteristic(String deviceId, String serviceUuid, String charUuid) =>
      _bleService.readCharacteristic(deviceId, serviceUuid, charUuid);

  Future<void> writeCharacteristic(
    String deviceId,
    String serviceUuid,
    String charUuid,
    List<int> value, {
    bool withResponse = true,
  }) =>
      _bleService.writeCharacteristic(deviceId, serviceUuid, charUuid, value,
          withResponse: withResponse);

  Stream<List<int>> subscribeToCharacteristic(
          String deviceId, String serviceUuid, String charUuid) =>
      _bleService.subscribeToCharacteristic(deviceId, serviceUuid, charUuid);

  Future<void> otaWrite(String deviceId, String serviceUuid, String charUuid, List<int> chunk) =>
      _bleService.otaWrite(deviceId, serviceUuid, charUuid, chunk);

  Future<void> otaWriteNoRsp(String deviceId, String serviceUuid, String charUuid, List<int> chunk) =>
      _bleService.otaWriteNoRsp(deviceId, serviceUuid, charUuid, chunk);

  Future<void> setConnectionPriority(String deviceId, ConnectionPriority priority) =>
      _bleService.setConnectionPriority(deviceId, priority);
}
