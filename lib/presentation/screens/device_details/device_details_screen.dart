import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/models/ble_device_model.dart';
import '../../blocs/device/device_bloc.dart';
import '../../blocs/characteristics/characteristics_bloc.dart';
import '../../widgets/common/connection_status_chip.dart';
import '../../widgets/common/signal_strength_widget.dart';
import '../gatt_services/gatt_services_screen.dart';
import '../../../core/utils/responsive.dart';

class DeviceDetailsScreen extends StatelessWidget {
  const DeviceDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<DeviceBloc, DeviceState>(
      listener: (context, state) {
        if (state.connectionStatus == DeviceConnectionStatus.disconnected) {
          Navigator.popUntil(context, (route) => route.isFirst);
        }
      },
      builder: (context, state) {
        final device = state.device;
        if (device == null) return const SizedBox.shrink();

        return Scaffold(
          appBar: AppBar(
            title: Text(device.displayName, style: const TextStyle(fontWeight: FontWeight.bold)),
            actions: [
              IconButton(
                icon: const Icon(Icons.bluetooth_disabled),
                tooltip: 'Disconnect',
                onPressed: () {
                  context.read<DeviceBloc>().add(DeviceDisconnectRequested());
                  context.read<CharacteristicsBloc>().add(CharacteristicsReset());
                },
              ),
            ],
          ),
          body: RefreshIndicator(
            onRefresh: () async => context.read<DeviceBloc>().add(DeviceServicesDiscoveryRequested()),
            child: ListView(
              padding: EdgeInsets.fromLTRB(
                16, 16, 16,
                16 + MediaQuery.paddingOf(context).bottom + (state.services.isNotEmpty ? 72 : 0),
              ),
              children: [
                _HeaderCard(state: state),
                const SizedBox(height: 16),
                _DeviceInfoSection(state: state),
                const SizedBox(height: 16),
                _ServicesSection(state: state),
                const SizedBox(height: 16),
                _CapabilitiesSection(state: state),
              ],
            ),
          ),
          floatingActionButton: state.services.isNotEmpty
              ? FloatingActionButton.extended(
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => MultiBlocProvider(
                      providers: [
                        BlocProvider.value(value: context.read<DeviceBloc>()),
                        BlocProvider.value(value: context.read<CharacteristicsBloc>()),
                      ],
                      child: const GattServicesScreen(),
                    )),
                  ),
                  icon: const Icon(Icons.developer_board),
                  label: const Text('Explore GATT'),
                )
              : null,
        );
      },
    );
  }
}

class _HeaderCard extends StatelessWidget {
  final DeviceState state;
  const _HeaderCard({required this.state});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final r = Responsive.of(context);
    final device = state.device!;
    final iconBoxSize = r.w(56);
    return Card(
      child: Padding(
        padding: EdgeInsets.all(r.w(20)),
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  width: iconBoxSize,
                  height: iconBoxSize,
                  decoration: BoxDecoration(
                    color: theme.colorScheme.primaryContainer,
                    borderRadius: BorderRadius.circular(r.w(14)),
                  ),
                  child: Icon(Icons.bluetooth_connected,
                      size: r.icon(28), color: theme.colorScheme.onPrimaryContainer),
                ),
                SizedBox(width: r.w(16)),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(device.displayName,
                          style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                      SizedBox(height: r.h(4)),
                      ConnectionStatusChip(status: state.connectionStatus),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: r.h(16)),
            const Divider(),
            SizedBox(height: r.h(8)),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _Stat(
                  icon: Icons.miscellaneous_services,
                  value: '${state.services.length}',
                  label: 'Services',
                ),
                _Stat(
                  icon: Icons.tune,
                  value: '${state.totalCharacteristics}',
                  label: 'Characteristics',
                ),
                _Stat(
                  icon: Icons.signal_cellular_alt,
                  value: '${device.rssi} dBm',
                  label: 'RSSI',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;
  const _Stat({required this.icon, required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      children: [
        Icon(icon, color: theme.colorScheme.primary),
        const SizedBox(height: 4),
        Text(value, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
        Text(label, style: theme.textTheme.bodySmall),
      ],
    );
  }
}

class _DeviceInfoSection extends StatelessWidget {
  final DeviceState state;
  const _DeviceInfoSection({required this.state});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final r = Responsive.of(context);
    final device = state.device!;
    return Card(
      child: Padding(
        padding: EdgeInsets.all(r.w(16)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Device Information', style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold)),
            SizedBox(height: r.h(12)),
            _InfoRow(label: 'Name', value: device.displayName),
            _InfoRow(label: 'Identifier', value: device.id, monospace: true),
            _InfoRow(label: 'Signal', child: SignalStrengthWidget(rssi: device.rssi)),
            _InfoRow(label: 'Status', child: ConnectionStatusChip(status: state.connectionStatus)),
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String? value;
  final bool monospace;
  final Widget? child;

  const _InfoRow({required this.label, this.value, this.monospace = false, this.child});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final r = Responsive.of(context);
    return Padding(
      padding: EdgeInsets.symmetric(vertical: r.h(6)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: r.w(100),
            child: Text(label, style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
          ),
          Expanded(
            child: child ??
                SelectableText(
                  value ?? '',
                  style: TextStyle(
                    fontFamily: monospace ? 'monospace' : null,
                    fontSize: r.sp(13),
                  ),
                ),
          ),
        ],
      ),
    );
  }
}

class _ServicesSection extends StatelessWidget {
  final DeviceState state;
  const _ServicesSection({required this.state});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Services', style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            if (state.isDiscoveringServices)
              const Center(child: Padding(
                padding: EdgeInsets.all(16),
                child: CircularProgressIndicator(),
              ))
            else if (state.services.isEmpty)
              const Text('No services discovered yet')
            else
              ...state.services.map((service) => ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.account_tree_outlined),
                    title: SelectableText(service.uuid, style: const TextStyle(fontFamily: 'monospace', fontSize: 12)),
                    subtitle: Text('${service.characteristics.length} characteristics'),
                    dense: true,
                  )),
          ],
        ),
      ),
    );
  }
}

class _CapabilitiesSection extends StatelessWidget {
  final DeviceState state;
  const _CapabilitiesSection({required this.state});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final allChars = state.services.expand((s) => s.characteristics).toList();
    final canRead = allChars.where((c) => c.canRead).length;
    final canWrite = allChars.where((c) => c.canWrite).length;
    final canNotify = allChars.where((c) => c.canNotify).length;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Capabilities', style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _CapabilityBadge(icon: Icons.download, label: 'Readable', count: canRead, color: Colors.blue),
                _CapabilityBadge(icon: Icons.upload, label: 'Writable', count: canWrite, color: Colors.orange),
                _CapabilityBadge(icon: Icons.notifications, label: 'Notifiable', count: canNotify, color: Colors.green),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _CapabilityBadge extends StatelessWidget {
  final IconData icon;
  final String label;
  final int count;
  final Color color;

  const _CapabilityBadge({required this.icon, required this.label, required this.count, required this.color});

  @override
  Widget build(BuildContext context) {
    final r = Responsive.of(context);
    final boxSize = r.w(48);
    return Column(
      children: [
        Container(
          width: boxSize,
          height: boxSize,
          decoration: BoxDecoration(
            color: color.withAlpha(30),
            borderRadius: BorderRadius.circular(r.w(12)),
          ),
          child: Icon(icon, color: color, size: r.icon(24)),
        ),
        SizedBox(height: r.h(6)),
        Text('$count', style: TextStyle(fontWeight: FontWeight.bold, color: color)),
        Text(label, style: TextStyle(fontSize: r.sp(11))),
      ],
    );
  }
}
