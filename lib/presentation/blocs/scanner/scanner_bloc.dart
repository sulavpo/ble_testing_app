import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../data/models/ble_device_model.dart';
import '../../../data/repositories/ble_repository_impl.dart';

part 'scanner_event.dart';
part 'scanner_state.dart';

class ScannerBloc extends Bloc<ScannerEvent, ScannerState> {
  final BleRepositoryImpl _repository;
  StreamSubscription<BleDeviceModel>? _deviceSubscription;
  Timer? _scanTimer;
  final Map<String, BleDeviceModel> _deviceMap = {};

  ScannerBloc(this._repository) : super(const ScannerState()) {
    on<ScannerPermissionRequested>(_onPermissionRequested);
    on<ScannerStartRequested>(_onStartScan);
    on<ScannerStopRequested>(_onStopScan);
    on<ScannerDeviceDiscovered>(_onDeviceDiscovered);
    on<ScannerSearchChanged>(_onSearchChanged);
    on<ScannerRefreshRequested>(_onRefresh);
  }

  Future<void> _onPermissionRequested(
      ScannerPermissionRequested event, Emitter<ScannerState> emit) async {
    final granted = await _repository.requestPermissions();
    if (granted) {
      emit(state.copyWith(permissionsGranted: true, status: ScannerStatus.stopped));
    } else {
      emit(state.copyWith(
        permissionsGranted: false,
        status: ScannerStatus.permissionDenied,
        errorMessage: 'Bluetooth permissions are required to scan for devices.',
      ));
    }
  }

  Future<void> _onStartScan(ScannerStartRequested event, Emitter<ScannerState> emit) async {
    final hasPermissions = await _repository.checkPermissions();
    if (!hasPermissions) {
      add(ScannerPermissionRequested());
      return;
    }

    _deviceMap.clear();
    emit(state.copyWith(status: ScannerStatus.scanning, devices: []));
    _repository.startScan();

    _deviceSubscription?.cancel();
    _deviceSubscription = _repository.deviceStream.listen((device) {
      add(ScannerDeviceDiscovered(device));
    });

    _scanTimer?.cancel();
    _scanTimer = Timer(const Duration(seconds: 15), () {
      if (!isClosed) add(ScannerStopRequested());
    });
  }

  void _onStopScan(ScannerStopRequested event, Emitter<ScannerState> emit) {
    _repository.stopScan();
    _deviceSubscription?.cancel();
    _scanTimer?.cancel();
    emit(state.copyWith(status: ScannerStatus.stopped));
  }

  void _onDeviceDiscovered(ScannerDeviceDiscovered event, Emitter<ScannerState> emit) {
    _deviceMap[event.device.id] = event.device;
    emit(state.copyWith(devices: List.from(_deviceMap.values)));
  }

  void _onSearchChanged(ScannerSearchChanged event, Emitter<ScannerState> emit) {
    emit(state.copyWith(searchQuery: event.query));
  }

  Future<void> _onRefresh(ScannerRefreshRequested event, Emitter<ScannerState> emit) async {
    if (state.isScanning) add(ScannerStopRequested());
    await Future.delayed(const Duration(milliseconds: 300));
    add(ScannerStartRequested());
  }

  @override
  Future<void> close() {
    _deviceSubscription?.cancel();
    _scanTimer?.cancel();
    _repository.stopScan();
    return super.close();
  }
}
