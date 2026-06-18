import 'package:equatable/equatable.dart';

enum BleLogOperation {
  scanStarted,
  scanStopped,
  deviceFound,
  deviceConnected,
  deviceDisconnected,
  connectionFailed,
  servicesDiscovered,
  characteristicRead,
  characteristicWritten,
  notificationReceived,
  permissionGranted,
  permissionDenied,
  error,
}

class BleLogModel extends Equatable {
  final String id;
  final DateTime timestamp;
  final BleLogOperation operation;
  final String result;
  final String? deviceId;

  const BleLogModel({
    required this.id,
    required this.timestamp,
    required this.operation,
    required this.result,
    this.deviceId,
  });

  String get operationLabel {
    switch (operation) {
      case BleLogOperation.scanStarted:
        return 'Scan Started';
      case BleLogOperation.scanStopped:
        return 'Scan Stopped';
      case BleLogOperation.deviceFound:
        return 'Device Found';
      case BleLogOperation.deviceConnected:
        return 'Device Connected';
      case BleLogOperation.deviceDisconnected:
        return 'Device Disconnected';
      case BleLogOperation.connectionFailed:
        return 'Connection Failed';
      case BleLogOperation.servicesDiscovered:
        return 'Services Discovered';
      case BleLogOperation.characteristicRead:
        return 'Characteristic Read';
      case BleLogOperation.characteristicWritten:
        return 'Characteristic Written';
      case BleLogOperation.notificationReceived:
        return 'Notification Received';
      case BleLogOperation.permissionGranted:
        return 'Permission Granted';
      case BleLogOperation.permissionDenied:
        return 'Permission Denied';
      case BleLogOperation.error:
        return 'Error';
    }
  }

  @override
  List<Object?> get props => [id, timestamp, operation, result, deviceId];
}
