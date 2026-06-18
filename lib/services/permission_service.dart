import 'package:permission_handler/permission_handler.dart';

class PermissionService {
  Future<bool> requestBlePermissions() async {
    final permissions = [
      Permission.bluetoothScan,
      Permission.bluetoothConnect,
      Permission.locationWhenInUse,
    ];

    final statuses = await permissions.request();
    return statuses.values.every((s) => s.isGranted);
  }

  Future<bool> checkBlePermissions() async {
    final scan = await Permission.bluetoothScan.status;
    final connect = await Permission.bluetoothConnect.status;
    final location = await Permission.locationWhenInUse.status;
    return scan.isGranted && connect.isGranted && location.isGranted;
  }

  Future<void> openSettings() => openAppSettings();
}
