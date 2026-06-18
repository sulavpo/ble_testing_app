import 'package:flutter/material.dart';
import '../../../data/models/ble_device_model.dart';
import '../../../core/utils/responsive.dart';

class ConnectionStatusChip extends StatelessWidget {
  final DeviceConnectionStatus status;

  const ConnectionStatusChip({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    final (label, color, icon) = switch (status) {
      DeviceConnectionStatus.connected => ('Connected', Colors.green, Icons.bluetooth_connected),
      DeviceConnectionStatus.connecting => ('Connecting', Colors.orange, Icons.bluetooth_searching),
      DeviceConnectionStatus.disconnecting => ('Disconnecting', Colors.orange, Icons.bluetooth_disabled),
      DeviceConnectionStatus.error => ('Error', Colors.red, Icons.error_outline),
      DeviceConnectionStatus.disconnected => ('Disconnected', Colors.grey, Icons.bluetooth_disabled),
    };
    final r = Responsive.of(context);

    return Chip(
      avatar: Icon(icon, size: r.icon(14), color: color),
      label: Text(label, style: TextStyle(fontSize: r.sp(11), color: color, fontWeight: FontWeight.w600)),
      backgroundColor: color.withAlpha(30),
      side: BorderSide(color: color.withAlpha(80)),
      padding: EdgeInsets.symmetric(horizontal: r.w(4)),
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
    );
  }
}
