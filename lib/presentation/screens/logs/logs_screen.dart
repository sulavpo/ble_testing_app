import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import '../../blocs/logs/logs_bloc.dart';
import '../../../data/models/ble_log_model.dart';
import '../../../core/di/injection.dart';

class LogsScreen extends StatelessWidget {
  const LogsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: getIt<LogsBloc>(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('BLE Logs', style: TextStyle(fontWeight: FontWeight.bold)),
          actions: [
            BlocBuilder<LogsBloc, LogsState>(
              builder: (context, state) => IconButton(
                icon: const Icon(Icons.delete_sweep),
                tooltip: 'Clear logs',
                onPressed: state.logs.isEmpty
                    ? null
                    : () => context.read<LogsBloc>().add(LogsCleared()),
              ),
            ),
          ],
        ),
        body: BlocBuilder<LogsBloc, LogsState>(
          builder: (context, state) {
            if (state.logs.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.receipt_long, size: 64, color: Theme.of(context).colorScheme.outlineVariant),
                    const SizedBox(height: 16),
                    const Text('No logs yet'),
                    const SizedBox(height: 8),
                    const Text('BLE operations will appear here', style: TextStyle(color: Colors.grey)),
                  ],
                ),
              );
            }

            return ListView.builder(
              padding: const EdgeInsets.all(8),
              itemCount: state.logs.length,
              itemBuilder: (context, index) {
                final log = state.logs[index];
                return _LogEntry(log: log);
              },
            );
          },
        ),
      ),
    );
  }
}

class _LogEntry extends StatelessWidget {
  final BleLogModel log;
  const _LogEntry({required this.log});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final (color, icon) = _operationStyle(log.operation);

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 2, horizontal: 4),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 16, color: color),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(log.operationLabel,
                          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 12, color: color)),
                      const Spacer(),
                      Text(
                        DateFormat('HH:mm:ss.SSS').format(log.timestamp),
                        style: const TextStyle(fontSize: 10, fontFamily: 'monospace', color: Colors.grey),
                      ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(log.result,
                      style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  (Color, IconData) _operationStyle(BleLogOperation op) {
    return switch (op) {
      BleLogOperation.scanStarted || BleLogOperation.scanStopped => (Colors.blue, Icons.search),
      BleLogOperation.deviceConnected => (Colors.green, Icons.bluetooth_connected),
      BleLogOperation.deviceDisconnected => (Colors.orange, Icons.bluetooth_disabled),
      BleLogOperation.connectionFailed => (Colors.red, Icons.error_outline),
      BleLogOperation.deviceFound => (Colors.teal, Icons.devices),
      BleLogOperation.characteristicRead => (Colors.indigo, Icons.download),
      BleLogOperation.characteristicWritten => (Colors.purple, Icons.upload),
      BleLogOperation.notificationReceived => (Colors.cyan, Icons.notifications),
      BleLogOperation.servicesDiscovered => (Colors.green, Icons.developer_board),
      BleLogOperation.permissionGranted => (Colors.green, Icons.check_circle),
      BleLogOperation.permissionDenied => (Colors.red, Icons.block),
      BleLogOperation.error => (Colors.red, Icons.error),
    };
  }
}
