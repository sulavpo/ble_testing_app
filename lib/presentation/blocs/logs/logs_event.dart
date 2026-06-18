part of 'logs_bloc.dart';

abstract class LogsEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LogsStartListening extends LogsEvent {}
class LogsCleared extends LogsEvent {}

class LogsEntryReceived extends LogsEvent {
  final BleLogModel log;
  LogsEntryReceived(this.log);
  @override
  List<Object?> get props => [log];
}
