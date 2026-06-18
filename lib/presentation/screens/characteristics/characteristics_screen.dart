import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../blocs/device/device_bloc.dart';
import '../../blocs/characteristics/characteristics_bloc.dart';
import '../../widgets/characteristics/characteristic_card.dart';
import '../../../core/utils/ble_utils.dart';

class CharacteristicsScreen extends StatelessWidget {
  final int serviceIndex;

  const CharacteristicsScreen({super.key, required this.serviceIndex});

  @override
  Widget build(BuildContext context) {
    // Read device state once — only rebuilds AppBar and list structure on device changes,
    // not on every characteristic operation update.
    final deviceState = context.watch<DeviceBloc>().state;

    if (serviceIndex >= deviceState.services.length) {
      return const Scaffold(body: Center(child: Text('Service not found')));
    }

    final service = deviceState.services[serviceIndex];
    final deviceId = deviceState.device?.id ?? '';

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Characteristics', style: TextStyle(fontWeight: FontWeight.bold)),
            Text(
              BleUtils.shortUuid(service.uuid),
              style: const TextStyle(fontSize: 12, fontFamily: 'monospace'),
            ),
          ],
        ),
      ),
      body: service.characteristics.isEmpty
          ? const Center(child: Text('No characteristics found'))
          : BlocBuilder<CharacteristicsBloc, CharacteristicsState>(
              builder: (context, charState) {
                return ListView.builder(
                  padding: EdgeInsets.fromLTRB(
                    16, 16, 16,
                    16 + MediaQuery.paddingOf(context).bottom,
                  ),
                  cacheExtent: 400,
                  itemCount: service.characteristics.length,
                  itemBuilder: (context, index) {
                    final char = service.characteristics[index];
                    return CharacteristicCard(
                      characteristic: char,
                      state: charState,
                      deviceId: deviceId,
                      onRead: (uuid) => context.read<CharacteristicsBloc>().add(
                            CharacteristicReadRequested(deviceId, service.uuid, uuid),
                          ),
                      onWrite: (uuid, value, withResponse) =>
                          context.read<CharacteristicsBloc>().add(
                                CharacteristicWriteRequested(
                                    deviceId, service.uuid, uuid, value,
                                    withResponse: withResponse),
                              ),
                      onSubscribe: (uuid) => context.read<CharacteristicsBloc>().add(
                            CharacteristicSubscribeRequested(deviceId, service.uuid, uuid),
                          ),
                      onUnsubscribe: (uuid) => context.read<CharacteristicsBloc>().add(
                            CharacteristicUnsubscribeRequested(uuid),
                          ),
                    );
                  },
                );
              },
            ),
    );
  }
}
