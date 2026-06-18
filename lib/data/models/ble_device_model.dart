import 'package:equatable/equatable.dart';

enum DeviceConnectionStatus { disconnected, connecting, connected, disconnecting, error }

class BleDeviceModel extends Equatable {
  final String id;
  final String name;
  final int rssi;
  final DeviceConnectionStatus connectionStatus;
  final List<String> serviceUuids;
  final DateTime lastSeen;

  const BleDeviceModel({
    required this.id,
    required this.name,
    required this.rssi,
    this.connectionStatus = DeviceConnectionStatus.disconnected,
    this.serviceUuids = const [],
    required this.lastSeen,
  });

  BleDeviceModel copyWith({
    String? id,
    String? name,
    int? rssi,
    DeviceConnectionStatus? connectionStatus,
    List<String>? serviceUuids,
    DateTime? lastSeen,
  }) {
    return BleDeviceModel(
      id: id ?? this.id,
      name: name ?? this.name,
      rssi: rssi ?? this.rssi,
      connectionStatus: connectionStatus ?? this.connectionStatus,
      serviceUuids: serviceUuids ?? this.serviceUuids,
      lastSeen: lastSeen ?? this.lastSeen,
    );
  }

  String get displayName => name.isNotEmpty ? name : 'Unknown Device';

  @override
  List<Object?> get props => [id, name, rssi, connectionStatus, serviceUuids, lastSeen];
}
