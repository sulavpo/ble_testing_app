import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/models/ble_device_model.dart';
import '../../blocs/device/device_bloc.dart';
import '../../blocs/characteristics/characteristics_bloc.dart';
import '../../widgets/common/signal_strength_widget.dart';
import '../../widgets/common/connection_status_chip.dart';
import '../light_control/light_control_screen.dart';
import '../../../core/di/injection.dart';
import '../../../core/utils/responsive.dart';

class DeviceConnectionScreen extends StatefulWidget {
  final BleDeviceModel device;

  const DeviceConnectionScreen({super.key, required this.device});

  @override
  State<DeviceConnectionScreen> createState() => _DeviceConnectionScreenState();
}

class _DeviceConnectionScreenState extends State<DeviceConnectionScreen> {
  late final DeviceBloc _deviceBloc;
  late final CharacteristicsBloc _characteristicsBloc;

  @override
  void initState() {
    super.initState();
    _deviceBloc = getIt<DeviceBloc>();
    _characteristicsBloc = getIt<CharacteristicsBloc>();
    // Ensure any previous BLE session is torn down before connecting.
    _deviceBloc.add(DeviceDisconnectRequested());
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _deviceBloc.add(DeviceConnectRequested(widget.device));
    });
  }

  @override
  void dispose() {
    // Only disconnect BLE if we haven't navigated forward to LightControlScreen.
    // The blocs are NOT closed here — LightControlScreen owns their lifecycle
    // after pushReplacement. Closing them here causes "Cannot add events after close".
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: _deviceBloc),
        BlocProvider.value(value: _characteristicsBloc),
      ],
      child: BlocConsumer<DeviceBloc, DeviceState>(
        listener: (context, state) {
          if (state.isConnected && state.services.isNotEmpty) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) => MultiBlocProvider(
                  providers: [
                    BlocProvider.value(value: _deviceBloc),
                    BlocProvider.value(value: _characteristicsBloc),
                  ],
                  child: const LightControlScreen(),
                ),
              ),
            );
          }
        },
        builder: (context, state) => _buildContent(context, state),
      ),
    );
  }

  Widget _buildContent(BuildContext context, DeviceState state) {
    final theme = Theme.of(context);
    final r = Responsive.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.device.displayName, style: const TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          if (state.connectionStatus == DeviceConnectionStatus.connecting ||
              state.connectionStatus == DeviceConnectionStatus.error)
            TextButton(
              onPressed: () {
                _deviceBloc.add(DeviceDisconnectRequested());
                Navigator.pop(context);
              },
              child: const Text('Cancel'),
            ),
        ],
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(r.w(32)),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildDeviceCard(theme, r),
              SizedBox(height: r.h(40)),
              _buildStatusSection(context, state, theme, r),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDeviceCard(ThemeData theme, Responsive r) {
    final iconBoxSize = r.w(72);
    return Card(
      child: Padding(
        padding: EdgeInsets.all(r.w(24)),
        child: Column(
          children: [
            Container(
              width: iconBoxSize,
              height: iconBoxSize,
              decoration: BoxDecoration(
                color: theme.colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(r.w(18)),
              ),
              child: Icon(Icons.bluetooth, size: r.icon(36), color: theme.colorScheme.onPrimaryContainer),
            ),
            SizedBox(height: r.h(16)),
            Text(widget.device.displayName,
                style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
            SizedBox(height: r.h(4)),
            SelectableText(
              widget.device.id,
              style: TextStyle(
                fontFamily: 'monospace',
                fontSize: r.sp(12),
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            SizedBox(height: r.h(12)),
            SignalStrengthWidget(rssi: widget.device.rssi),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusSection(BuildContext context, DeviceState state, ThemeData theme, Responsive r) {
    return Column(
      children: [
        ConnectionStatusChip(status: state.connectionStatus),
        SizedBox(height: r.h(24)),
        if (state.isConnecting) ...[
          const CircularProgressIndicator(),
          SizedBox(height: r.h(16)),
          Text(
            state.isDiscoveringServices ? 'Discovering services...' : 'Connecting to device...',
            style: theme.textTheme.bodyLarge,
          ),
          SizedBox(height: r.h(8)),
          Text(
            'This may take a few seconds',
            style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant),
          ),
        ],
        if (state.connectionStatus == DeviceConnectionStatus.error) ...[
          Icon(Icons.error_outline, color: theme.colorScheme.error, size: r.icon(48)),
          SizedBox(height: r.h(16)),
          Text('Connection Failed', style: theme.textTheme.titleMedium?.copyWith(color: theme.colorScheme.error)),
          SizedBox(height: r.h(8)),
          Text(
            state.errorMessage ?? 'Could not connect to the device',
            style: theme.textTheme.bodySmall,
            textAlign: TextAlign.center,
          ),
          SizedBox(height: r.h(24)),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              OutlinedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Go Back'),
              ),
              SizedBox(width: r.w(12)),
              FilledButton.icon(
                onPressed: () => context.read<DeviceBloc>().add(DeviceConnectRequested(widget.device)),
                icon: const Icon(Icons.refresh),
                label: const Text('Retry'),
              ),
            ],
          ),
        ],
      ],
    );
  }
}
