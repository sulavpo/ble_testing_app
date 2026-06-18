part of 'device_bloc.dart';

abstract class DeviceEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class DeviceConnectRequested extends DeviceEvent {
  final BleDeviceModel device;
  DeviceConnectRequested(this.device);
  @override
  List<Object?> get props => [device];
}

class DeviceDisconnectRequested extends DeviceEvent {}

class DeviceConnectionStateUpdated extends DeviceEvent {
  final DeviceConnectionStatus status;
  DeviceConnectionStateUpdated(this.status);
  @override
  List<Object?> get props => [status];
}

class DeviceServicesDiscoveryRequested extends DeviceEvent {}
