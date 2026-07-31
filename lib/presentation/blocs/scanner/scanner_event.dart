part of 'scanner_bloc.dart';

abstract class ScannerEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class ScannerStartRequested extends ScannerEvent {}
class ScannerStopRequested extends ScannerEvent {}
class ScannerDeviceDiscovered extends ScannerEvent {
  final BleDeviceModel device;
  ScannerDeviceDiscovered(this.device);
  @override
  List<Object?> get props => [device];
}
class ScannerPermissionRequested extends ScannerEvent {}
class ScannerSearchChanged extends ScannerEvent {
  final String query;
  ScannerSearchChanged(this.query);
  @override
  List<Object?> get props => [query];
}
class ScannerRefreshRequested extends ScannerEvent {}

// Multi-select events
class ScannerDeviceToggleSelected extends ScannerEvent {
  final BleDeviceModel device;
  ScannerDeviceToggleSelected(this.device);
  @override
  List<Object?> get props => [device.id];
}
class ScannerSelectionCleared extends ScannerEvent {}
