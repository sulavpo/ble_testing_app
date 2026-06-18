import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../data/models/ble_log_model.dart';
import '../../../data/repositories/ble_repository_impl.dart';
import '../../../core/constants/ble_constants.dart';

part 'logs_event.dart';
part 'logs_state.dart';

class LogsBloc extends Bloc<LogsEvent, LogsState> {
  final BleRepositoryImpl _repository;
  StreamSubscription<BleLogModel>? _logSubscription;

  LogsBloc(this._repository) : super(const LogsState()) {
    on<LogsStartListening>(_onStartListening);
    on<LogsEntryReceived>(_onEntryReceived);
    on<LogsCleared>(_onCleared);
  }

  void _onStartListening(LogsStartListening event, Emitter<LogsState> emit) {
    _logSubscription?.cancel();
    _logSubscription = _repository.logStream.listen((log) {
      if (!isClosed) add(LogsEntryReceived(log));
    });
  }

  void _onEntryReceived(LogsEntryReceived event, Emitter<LogsState> emit) {
    final logs = [event.log, ...state.logs];
    if (logs.length > BleConstants.maxLogEntries) logs.removeLast();
    emit(state.copyWith(logs: logs));
  }

  void _onCleared(LogsCleared event, Emitter<LogsState> emit) {
    emit(state.copyWith(logs: []));
  }

  @override
  Future<void> close() {
    _logSubscription?.cancel();
    return super.close();
  }
}
