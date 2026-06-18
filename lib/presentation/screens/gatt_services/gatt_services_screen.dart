import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../blocs/device/device_bloc.dart';
import '../../blocs/characteristics/characteristics_bloc.dart';
import '../../../core/utils/ble_utils.dart';
import '../../../core/utils/responsive.dart';
import '../characteristics/characteristics_screen.dart';

class GattServicesScreen extends StatelessWidget {
  const GattServicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('GATT Services', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: BlocBuilder<DeviceBloc, DeviceState>(
        builder: (context, state) {
          if (state.services.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.developer_board, size: 64, color: Colors.grey),
                  const SizedBox(height: 16),
                  const Text('No services discovered'),
                  const SizedBox(height: 16),
                  FilledButton.icon(
                    onPressed: () => context.read<DeviceBloc>().add(DeviceServicesDiscoveryRequested()),
                    icon: const Icon(Icons.refresh),
                    label: const Text('Discover Services'),
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: EdgeInsets.fromLTRB(
              16, 16, 16,
              16 + MediaQuery.paddingOf(context).bottom,
            ),
            cacheExtent: 400,
            itemCount: state.services.length,
            itemBuilder: (context, index) {
              final service = state.services[index];
              return _ServiceCard(
                service: service,
                deviceId: state.device?.id ?? '',
                onExploreTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => MultiBlocProvider(
                      providers: [
                        BlocProvider.value(value: context.read<DeviceBloc>()),
                        BlocProvider.value(value: context.read<CharacteristicsBloc>()),
                      ],
                      child: CharacteristicsScreen(serviceIndex: index),
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class _ServiceCard extends StatefulWidget {
  final dynamic service;
  final String deviceId;
  final VoidCallback onExploreTap;

  const _ServiceCard({required this.service, required this.deviceId, required this.onExploreTap});

  @override
  State<_ServiceCard> createState() => _ServiceCardState();
}

class _ServiceCardState extends State<_ServiceCard> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final r = Responsive.of(context);
    final service = widget.service;
    final iconBoxSize = r.w(44);
    return Card(
      margin: EdgeInsets.only(bottom: r.h(12)),
      child: Column(
        children: [
          InkWell(
            onTap: () => setState(() => _expanded = !_expanded),
            borderRadius: BorderRadius.circular(r.w(16)),
            child: Padding(
              padding: EdgeInsets.all(r.w(16)),
              child: Row(
                children: [
                  Container(
                    width: iconBoxSize,
                    height: iconBoxSize,
                    decoration: BoxDecoration(
                      color: theme.colorScheme.tertiaryContainer,
                      borderRadius: BorderRadius.circular(r.w(12)),
                    ),
                    child: Icon(Icons.account_tree, color: theme.colorScheme.onTertiaryContainer, size: r.icon(22)),
                  ),
                  SizedBox(width: r.w(12)),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Flexible(
                              child: Text(BleUtils.shortUuid(service.uuid.toString()),
                                  style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold, fontFamily: 'monospace')),
                            ),
                            SizedBox(width: r.w(8)),
                            if (service.isPrimary)
                              Container(
                                padding: EdgeInsets.symmetric(horizontal: r.w(6), vertical: r.h(2)),
                                decoration: BoxDecoration(
                                  color: theme.colorScheme.primaryContainer,
                                  borderRadius: BorderRadius.circular(r.w(6)),
                                ),
                                child: Text('PRIMARY',
                                    style: TextStyle(fontSize: r.sp(9), color: theme.colorScheme.onPrimaryContainer, fontWeight: FontWeight.bold)),
                              ),
                          ],
                        ),
                        SizedBox(height: r.h(2)),
                        Text('${service.characteristics.length} characteristics',
                            style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.explore),
                    tooltip: 'Explore',
                    onPressed: widget.onExploreTap,
                  ),
                  Icon(_expanded ? Icons.expand_less : Icons.expand_more),
                ],
              ),
            ),
          ),
          if (_expanded) ...[
            Divider(height: 1, indent: r.w(16), endIndent: r.w(16)),
            Padding(
              padding: EdgeInsets.all(r.w(16)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Full UUID', style: theme.textTheme.labelSmall),
                  SelectableText(service.uuid.toString(),
                      style: TextStyle(fontFamily: 'monospace', fontSize: r.sp(12))),
                  SizedBox(height: r.h(12)),
                  Text('Characteristics', style: theme.textTheme.labelSmall),
                  SizedBox(height: r.h(4)),
                  ...service.characteristics.map((char) => Padding(
                        padding: EdgeInsets.symmetric(vertical: r.h(4)),
                        child: Row(
                          children: [
                            Icon(Icons.tune, size: r.icon(16), color: Colors.grey),
                            SizedBox(width: r.w(8)),
                            Expanded(
                              child: Text(
                                BleUtils.shortUuid(char.uuid.toString()),
                                style: TextStyle(fontFamily: 'monospace', fontSize: r.sp(12)),
                              ),
                            ),
                            Wrap(
                              spacing: r.w(4),
                              children: char.propertiesList
                                  .map<Widget>((p) => Container(
                                        padding: EdgeInsets.symmetric(horizontal: r.w(4), vertical: r.h(1)),
                                        decoration: BoxDecoration(
                                          color: theme.colorScheme.surfaceContainerHighest,
                                          borderRadius: BorderRadius.circular(r.w(4)),
                                        ),
                                        child: Text(p, style: TextStyle(fontSize: r.sp(9))),
                                      ))
                                  .toList(),
                            ),
                          ],
                        ),
                      )),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
