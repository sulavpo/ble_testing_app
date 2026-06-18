import 'package:flutter/material.dart';
import '../../../core/utils/ble_utils.dart';
import '../../../core/utils/responsive.dart';

class SignalStrengthWidget extends StatelessWidget {
  final int rssi;
  final bool showLabel;

  const SignalStrengthWidget({super.key, required this.rssi, this.showLabel = true});

  @override
  Widget build(BuildContext context) {
    final strength = BleUtils.rssiToSignalStrength(rssi);
    final color = BleUtils.signalStrengthColor(strength);
    final icon = BleUtils.signalStrengthIcon(strength);
    final label = BleUtils.signalStrengthLabel(strength);
    final r = Responsive.of(context);

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: color, size: r.icon(18)),
        SizedBox(width: r.w(4)),
        if (showLabel) ...[
          Text('$rssi dBm', style: TextStyle(fontSize: r.sp(12), color: color, fontWeight: FontWeight.w600)),
          SizedBox(width: r.w(4)),
          Text(label, style: TextStyle(fontSize: r.sp(11), color: color.withAlpha(180))),
        ],
      ],
    );
  }
}
