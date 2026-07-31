import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:package_info_plus/package_info_plus.dart';
import '../../blocs/scanner/scanner_bloc.dart';
import '../../blocs/logs/logs_bloc.dart';
import '../../widgets/scanner/device_list_item.dart';
import '../../widgets/scanner/scanning_animation.dart';
import '../device_connection/device_connection_screen.dart';
import '../logs/logs_screen.dart';
import '../multi_device/multi_device_control_screen.dart';
import '../../../data/models/ble_device_model.dart';
import '../../../core/di/injection.dart';

class ScannerScreen extends StatefulWidget {
  const ScannerScreen({super.key});

  @override
  State<ScannerScreen> createState() => _ScannerScreenState();
}

class _ScannerScreenState extends State<ScannerScreen> {
  final _searchController = TextEditingController();
  String _version = '';

  @override
  void initState() {
    super.initState();
    PackageInfo.fromPlatform().then((info) {
      if (mounted) setState(() => _version = 'v${info.version}+${info.buildNumber}');
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ScannerBloc>().add(ScannerPermissionRequested());
      getIt<LogsBloc>().add(LogsStartListening());
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return BlocBuilder<ScannerBloc, ScannerState>(
      builder: (context, state) {
        final inSelection = state.isSelectionMode;
        final selectedCount = state.selectedDeviceIds.length;

        return PopScope(
          canPop: !inSelection,
          onPopInvokedWithResult: (didPop, _) {
            if (!didPop) context.read<ScannerBloc>().add(ScannerSelectionCleared());
          },
          child: Scaffold(
            appBar: AppBar(
              title: inSelection
                  ? Text('$selectedCount selected',
                      style: const TextStyle(fontWeight: FontWeight.bold))
                  : const Text('BLE Device Scanner', style: TextStyle(fontWeight: FontWeight.bold)),
              leading: inSelection
                  ? IconButton(
                      icon: const Icon(Icons.close),
                      tooltip: 'Cancel selection',
                      onPressed: () => context.read<ScannerBloc>().add(ScannerSelectionCleared()),
                    )
                  : null,
              actions: [
                if (!inSelection)
                  IconButton(
                    icon: const Icon(Icons.list_alt),
                    tooltip: 'Logs',
                    onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const LogsScreen())),
                  ),
                const SizedBox(width: 8),
              ],
            ),
            body: RefreshIndicator(
              onRefresh: () async {
                context.read<ScannerBloc>().add(ScannerRefreshRequested());
                await Future.delayed(const Duration(seconds: 1));
              },
              child: CustomScrollView(
                slivers: [
                  SliverToBoxAdapter(child: _buildHeader(context, state, theme)),
                  if (inSelection)
                    SliverToBoxAdapter(child: _buildSelectionBanner(context, state, theme)),
                  if (state.status == ScannerStatus.permissionDenied)
                    SliverFillRemaining(child: _buildPermissionDenied(context, theme))
                  else if (state.filteredDevices.isEmpty && state.status != ScannerStatus.scanning)
                    SliverFillRemaining(child: _buildEmpty(context, state, theme))
                  else
                    SliverList.builder(
                      itemCount: state.filteredDevices.length,
                      itemBuilder: (context, index) {
                        final device = state.filteredDevices[index];
                        final isSelected = state.isSelected(device.id);
                        return DeviceListItem(
                          device: device,
                          onConnect: () => _navigateToDevice(context, device),
                          isSelectionMode: inSelection,
                          isSelected: isSelected,
                          canSelect: state.canSelectMore || isSelected,
                          onLongPress: () => context
                              .read<ScannerBloc>()
                              .add(ScannerDeviceToggleSelected(device)),
                          onToggleSelect: () => context
                              .read<ScannerBloc>()
                              .add(ScannerDeviceToggleSelected(device)),
                        );
                      },
                    ),
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.only(
                        top: 24,
                        bottom: 80 + MediaQuery.paddingOf(context).bottom,
                      ),
                      child: Center(
                        child: Text(
                          _version,
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: Theme.of(context).colorScheme.onSurfaceVariant.withAlpha(120),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            floatingActionButton: inSelection
                ? FloatingActionButton.extended(
                    onPressed: selectedCount > 0
                        ? () => _navigateToMultiDevice(context, state)
                        : null,
                    icon: const Icon(Icons.bolt),
                    label: Text('Connect $selectedCount Device${selectedCount == 1 ? '' : 's'}'),
                  )
                : FloatingActionButton.extended(
                    onPressed: state.isScanning
                        ? () => context.read<ScannerBloc>().add(ScannerStopRequested())
                        : () => context.read<ScannerBloc>().add(ScannerStartRequested()),
                    icon: Icon(state.isScanning ? Icons.stop : Icons.search),
                    label: Text(state.isScanning ? 'Stop Scan' : 'Start Scan'),
                    backgroundColor: state.isScanning ? theme.colorScheme.errorContainer : null,
                    foregroundColor: state.isScanning ? theme.colorScheme.onErrorContainer : null,
                  ),
          ),
        );
      },
    );
  }

  Widget _buildSelectionBanner(BuildContext context, ScannerState state, ThemeData theme) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: theme.colorScheme.primaryContainer.withAlpha(160),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(Icons.info_outline, size: 16, color: theme.colorScheme.primary),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              'Long press to select — tap "Connect X Devices" to proceed',
              style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onPrimaryContainer),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context, ScannerState state, ThemeData theme) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          if (state.isScanning)
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: theme.colorScheme.primaryContainer.withAlpha(80),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  const ScanningAnimation(),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Scanning...', style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold)),
                        Text('${state.filteredDevices.length} device(s) found',
                            style: theme.textTheme.bodySmall),
                      ],
                    ),
                  ),
                ],
              ),
            )
          else if (state.devices.isNotEmpty)
            Row(
              children: [
                Text('${state.filteredDevices.length} device(s) found',
                    style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600)),
                const Spacer(),
                TextButton.icon(
                  onPressed: () => context.read<ScannerBloc>().add(ScannerRefreshRequested()),
                  icon: const Icon(Icons.refresh, size: 16),
                  label: const Text('Refresh'),
                ),
              ],
            ),
          const SizedBox(height: 12),
          SearchBar(
            controller: _searchController,
            hintText: 'Search by name or MAC address',
            leading: const Icon(Icons.search),
            trailing: [
              if (_searchController.text.isNotEmpty)
                IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    _searchController.clear();
                    context.read<ScannerBloc>().add(ScannerSearchChanged(''));
                  },
                ),
            ],
            onChanged: (q) => context.read<ScannerBloc>().add(ScannerSearchChanged(q)),
          ),
        ],
      ),
    );
  }

  Widget _buildEmpty(BuildContext context, ScannerState state, ThemeData theme) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.bluetooth_searching, size: 80, color: theme.colorScheme.outlineVariant),
          const SizedBox(height: 16),
          Text(
            state.searchQuery.isNotEmpty ? 'No matching devices' : 'No devices found',
            style: theme.textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          Text(
            state.searchQuery.isNotEmpty
                ? 'Try a different search term'
                : 'Tap "Start Scan" to search for nearby BLE devices',
            style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildPermissionDenied(BuildContext context, ThemeData theme) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.bluetooth_disabled, size: 80, color: theme.colorScheme.error),
            const SizedBox(height: 16),
            Text('Bluetooth Permission Required', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text(
              'This app requires Bluetooth and Location permissions to scan for BLE devices.',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: () => context.read<ScannerBloc>().add(ScannerPermissionRequested()),
              icon: const Icon(Icons.security),
              label: const Text('Grant Permissions'),
            ),
          ],
        ),
      ),
    );
  }

  void _navigateToDevice(BuildContext context, BleDeviceModel device) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => DeviceConnectionScreen(device: device),
      ),
    );
  }

  void _navigateToMultiDevice(BuildContext context, ScannerState state) {
    final selected = state.devices
        .where((d) => state.selectedDeviceIds.contains(d.id))
        .toList();
    // Stop scan before connecting — Android cannot scan + multi-connect simultaneously.
    context.read<ScannerBloc>()
      ..add(ScannerStopRequested())
      ..add(ScannerSelectionCleared());
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => MultiDeviceControlScreen(devices: selected),
      ),
    );
  }
}
