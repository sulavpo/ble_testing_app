part of 'device_bloc.dart';

class DeviceState extends Equatable {
  final BleDeviceModel? device;
  final DeviceConnectionStatus connectionStatus;
  final List<BleServiceModel> services;
  final String? errorMessage;
  final bool isDiscoveringServices;

  const DeviceState({
    this.device,
    this.connectionStatus = DeviceConnectionStatus.disconnected,
    this.services = const [],
    this.errorMessage,
    this.isDiscoveringServices = false,
  });

  bool get isConnected => connectionStatus == DeviceConnectionStatus.connected;
  bool get isConnecting => connectionStatus == DeviceConnectionStatus.connecting;

  int get totalCharacteristics =>
      services.fold(0, (sum, s) => sum + s.characteristics.length);

  DeviceState copyWith({
    BleDeviceModel? device,
    DeviceConnectionStatus? connectionStatus,
    List<BleServiceModel>? services,
    String? errorMessage,
    bool? isDiscoveringServices,
  }) {
    return DeviceState(
      device: device ?? this.device,
      connectionStatus: connectionStatus ?? this.connectionStatus,
      services: services ?? this.services,
      errorMessage: errorMessage ?? this.errorMessage,
      isDiscoveringServices: isDiscoveringServices ?? this.isDiscoveringServices,
    );
  }

  @override
  List<Object?> get props => [device, connectionStatus, services, errorMessage, isDiscoveringServices];
}
