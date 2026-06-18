import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../data/models/ble_service_model.dart';
import '../../../data/repositories/ble_repository_impl.dart';

part 'characteristics_event.dart';
part 'characteristics_state.dart';

class CharacteristicsBloc extends Bloc<CharacteristicsEvent, CharacteristicsState> {
  final BleRepositoryImpl _repository;
  final Map<String, StreamSubscription<List<int>>> _subscriptions = {};

  CharacteristicsBloc(this._repository) : super(const CharacteristicsState()) {
    on<CharacteristicReadRequested>(_onRead);
    on<CharacteristicWriteRequested>(_onWrite);
    on<CharacteristicSubscribeRequested>(_onSubscribe);
    on<CharacteristicUnsubscribeRequested>(_onUnsubscribe);
    on<CharacteristicNotificationReceived>(_onNotificationReceived);
    on<CharacteristicsReset>(_onReset);
  }

  Future<void> _onRead(CharacteristicReadRequested event, Emitter<CharacteristicsState> emit) async {
    final results = Map<String, CharacteristicOperationResult>.from(state.operationResults);
    results[event.charUuid] = CharacteristicOperationResult(
      charUuid: event.charUuid,
      status: CharacteristicOperationStatus.loading,
      operationType: 'read',
    );
    emit(state.copyWith(operationResults: results));

    try {
      final value = await _repository.readCharacteristic(event.deviceId, event.serviceUuid, event.charUuid);
      final values = Map<String, List<int>>.from(state.characteristicValues);
      values[event.charUuid] = value;
      results[event.charUuid] = CharacteristicOperationResult(
        charUuid: event.charUuid,
        status: CharacteristicOperationStatus.success,
        value: value,
        operationType: 'read',
      );
      emit(state.copyWith(characteristicValues: values, operationResults: results));
    } catch (e) {
      results[event.charUuid] = CharacteristicOperationResult(
        charUuid: event.charUuid,
        status: CharacteristicOperationStatus.failure,
        error: e.toString(),
        operationType: 'read',
      );
      emit(state.copyWith(operationResults: results));
    }
  }

  Future<void> _onWrite(CharacteristicWriteRequested event, Emitter<CharacteristicsState> emit) async {
    final results = Map<String, CharacteristicOperationResult>.from(state.operationResults);
    results[event.charUuid] = CharacteristicOperationResult(
      charUuid: event.charUuid,
      status: CharacteristicOperationStatus.loading,
      operationType: 'write',
    );
    emit(state.copyWith(operationResults: results));

    try {
      await _repository.writeCharacteristic(
        event.deviceId, event.serviceUuid, event.charUuid, event.value,
        withResponse: event.withResponse,
      );
      results[event.charUuid] = CharacteristicOperationResult(
        charUuid: event.charUuid,
        status: CharacteristicOperationStatus.success,
        operationType: 'write',
      );
      emit(state.copyWith(operationResults: results));
    } catch (e) {
      results[event.charUuid] = CharacteristicOperationResult(
        charUuid: event.charUuid,
        status: CharacteristicOperationStatus.failure,
        error: e.toString(),
        operationType: 'write',
      );
      emit(state.copyWith(operationResults: results));
    }
  }

  Future<void> _onSubscribe(CharacteristicSubscribeRequested event, Emitter<CharacteristicsState> emit) async {
    if (state.isSubscribed(event.charUuid)) return;

    final subscribed = Set<String>.from(state.subscribedCharacteristics)..add(event.charUuid);
    emit(state.copyWith(subscribedCharacteristics: subscribed));

    final sub = _repository
        .subscribeToCharacteristic(event.deviceId, event.serviceUuid, event.charUuid)
        .listen((value) {
      if (!isClosed) add(CharacteristicNotificationReceived(event.charUuid, value));
    });
    _subscriptions[event.charUuid] = sub;
  }

  void _onUnsubscribe(CharacteristicUnsubscribeRequested event, Emitter<CharacteristicsState> emit) {
    _subscriptions[event.charUuid]?.cancel();
    _subscriptions.remove(event.charUuid);
    final subscribed = Set<String>.from(state.subscribedCharacteristics)..remove(event.charUuid);
    emit(state.copyWith(subscribedCharacteristics: subscribed));
  }

  void _onNotificationReceived(CharacteristicNotificationReceived event, Emitter<CharacteristicsState> emit) {
    final values = Map<String, List<int>>.from(state.characteristicValues);
    values[event.charUuid] = event.value;

    final notifs = Map<String, List<CharacteristicNotification>>.from(state.notifications);
    final existing = List<CharacteristicNotification>.from(notifs[event.charUuid] ?? []);
    existing.insert(0, CharacteristicNotification(timestamp: DateTime.now(), value: event.value));
    if (existing.length > 50) existing.removeLast();
    notifs[event.charUuid] = existing;

    emit(state.copyWith(characteristicValues: values, notifications: notifs));
  }

  void _onReset(CharacteristicsReset event, Emitter<CharacteristicsState> emit) {
    for (final sub in _subscriptions.values) { sub.cancel(); }
    _subscriptions.clear();
    emit(const CharacteristicsState());
  }

  @override
  Future<void> close() {
    for (final sub in _subscriptions.values) { sub.cancel(); }
    return super.close();
  }
}
