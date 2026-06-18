import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../data/models/ble_device_model.dart';
import '../../../data/models/ble_service_model.dart';
import '../../../data/repositories/ble_repository_impl.dart';

part 'device_event.dart';
part 'device_state.dart';

class DeviceBloc extends Bloc<DeviceEvent, DeviceState> {
  final BleRepositoryImpl _repository;
  StreamSubscription<DeviceConnectionStatus>? _connectionSubscription;

  DeviceBloc(this._repository) : super(const DeviceState()) {
    on<DeviceConnectRequested>(_onConnect);
    on<DeviceDisconnectRequested>(_onDisconnect);
    on<DeviceConnectionStateUpdated>(_onConnectionStateUpdated);
    on<DeviceServicesDiscoveryRequested>(_onDiscoverServices);
  }

  Future<void> _onConnect(DeviceConnectRequested event, Emitter<DeviceState> emit) async {
    emit(state.copyWith(
      device: event.device,
      connectionStatus: DeviceConnectionStatus.connecting,
      services: [],
      errorMessage: null,
    ));

    _connectionSubscription?.cancel();
    _connectionSubscription = _repository.connectionStream.listen((status) {
      if (!isClosed) add(DeviceConnectionStateUpdated(status));
    });

    try {
      await _repository.connectToDevice(event.device.id);
    } catch (e) {
      if (!isClosed) {
        emit(state.copyWith(
          connectionStatus: DeviceConnectionStatus.error,
          errorMessage: e.toString(),
        ));
      }
    }
  }

  void _onDisconnect(DeviceDisconnectRequested event, Emitter<DeviceState> emit) {
    _repository.disconnect();
    _connectionSubscription?.cancel();
    emit(state.copyWith(
      connectionStatus: DeviceConnectionStatus.disconnected,
      services: [],
    ));
  }

  Future<void> _onConnectionStateUpdated(
      DeviceConnectionStateUpdated event, Emitter<DeviceState> emit) async {
    emit(state.copyWith(connectionStatus: event.status));
    if (event.status == DeviceConnectionStatus.connected) {
      add(DeviceServicesDiscoveryRequested());
    }
  }

  Future<void> _onDiscoverServices(
      DeviceServicesDiscoveryRequested event, Emitter<DeviceState> emit) async {
    if (state.device == null) return;
    emit(state.copyWith(isDiscoveringServices: true));
    try {
      final services = await _repository.discoverServices(state.device!.id);
      emit(state.copyWith(services: services, isDiscoveringServices: false));
    } catch (e) {
      emit(state.copyWith(
        isDiscoveringServices: false,
        errorMessage: 'Service discovery failed: $e',
      ));
    }
  }

  @override
  Future<void> close() {
    _connectionSubscription?.cancel();
    return super.close();
  }
}
