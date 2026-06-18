part of 'logs_bloc.dart';

class LogsState extends Equatable {
  final List<BleLogModel> logs;

  const LogsState({this.logs = const []});

  LogsState copyWith({List<BleLogModel>? logs}) => LogsState(logs: logs ?? this.logs);

  @override
  List<Object?> get props => [logs];
}
