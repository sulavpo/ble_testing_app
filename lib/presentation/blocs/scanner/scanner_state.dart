part of 'scanner_bloc.dart';

enum ScannerStatus { initial, permissionDenied, scanning, stopped, error }

class ScannerState extends Equatable {
  final ScannerStatus status;
  final List<BleDeviceModel> devices;
  final String searchQuery;
  final String? errorMessage;
  final bool permissionsGranted;
  final Set<String> selectedDeviceIds;

  static const int maxSelection = 20;

  const ScannerState({
    this.status = ScannerStatus.initial,
    this.devices = const [],
    this.searchQuery = '',
    this.errorMessage,
    this.permissionsGranted = false,
    this.selectedDeviceIds = const {},
  });

  bool get isSelectionMode => selectedDeviceIds.isNotEmpty;
  bool isSelected(String deviceId) => selectedDeviceIds.contains(deviceId);
  bool get canSelectMore => selectedDeviceIds.length < maxSelection;

  List<BleDeviceModel> get filteredDevices {
    var list = devices
        .where((d) => d.displayName.toUpperCase().startsWith('HYP'))
        .toList();
    if (searchQuery.isNotEmpty) {
      final q = searchQuery.toLowerCase();
      list = list.where((d) =>
        d.displayName.toLowerCase().contains(q) || d.id.toLowerCase().contains(q)
      ).toList();
    }
    list.sort((a, b) => b.rssi.compareTo(a.rssi));
    return list;
  }

  bool get isScanning => status == ScannerStatus.scanning;

  ScannerState copyWith({
    ScannerStatus? status,
    List<BleDeviceModel>? devices,
    String? searchQuery,
    String? errorMessage,
    bool? permissionsGranted,
    Set<String>? selectedDeviceIds,
  }) {
    return ScannerState(
      status: status ?? this.status,
      devices: devices ?? this.devices,
      searchQuery: searchQuery ?? this.searchQuery,
      errorMessage: errorMessage ?? this.errorMessage,
      permissionsGranted: permissionsGranted ?? this.permissionsGranted,
      selectedDeviceIds: selectedDeviceIds ?? this.selectedDeviceIds,
    );
  }

  @override
  List<Object?> get props => [status, devices, searchQuery, errorMessage, permissionsGranted, selectedDeviceIds];
}
