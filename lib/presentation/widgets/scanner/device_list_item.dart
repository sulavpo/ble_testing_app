import 'package:flutter/material.dart';
import '../../../data/models/ble_device_model.dart';
import '../common/signal_strength_widget.dart';
import '../common/connection_status_chip.dart';
import '../../../core/utils/responsive.dart';

class DeviceListItem extends StatelessWidget {
  final BleDeviceModel device;
  final VoidCallback onConnect;
  final bool isSelectionMode;
  final bool isSelected;
  final bool canSelect;
  final VoidCallback? onLongPress;
  final VoidCallback? onToggleSelect;

  const DeviceListItem({
    super.key,
    required this.device,
    required this.onConnect,
    this.isSelectionMode = false,
    this.isSelected = false,
    this.canSelect = true,
    this.onLongPress,
    this.onToggleSelect,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final r = Responsive.of(context);
    final isConnected = device.connectionStatus == DeviceConnectionStatus.connected;
    final iconSize = r.w(48);
    final dimmed = isSelectionMode && !isSelected && !canSelect;

    return Card(
      margin: EdgeInsets.symmetric(horizontal: r.w(16), vertical: r.h(6)),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(r.w(16)),
        side: isSelected
            ? BorderSide(color: theme.colorScheme.primary, width: 2)
            : BorderSide.none,
      ),
      child: InkWell(
        onTap: isSelectionMode ? onToggleSelect : onConnect,
        onLongPress: onLongPress,
        borderRadius: BorderRadius.circular(r.w(16)),
        child: AnimatedOpacity(
          duration: const Duration(milliseconds: 150),
          opacity: dimmed ? 0.45 : 1.0,
          child: Padding(
            padding: EdgeInsets.all(r.w(16)),
            child: Row(
              children: [
                // Checkbox shown in selection mode, BT icon otherwise
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 200),
                  child: isSelectionMode
                      ? SizedBox(
                          key: const ValueKey('checkbox'),
                          width: iconSize,
                          height: iconSize,
                          child: Center(
                            child: Checkbox(
                              value: isSelected,
                              onChanged: canSelect || isSelected
                                  ? (_) => onToggleSelect?.call()
                                  : null,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(r.w(4)),
                              ),
                            ),
                          ),
                        )
                      : Container(
                          key: const ValueKey('bticon'),
                          width: iconSize,
                          height: iconSize,
                          decoration: BoxDecoration(
                            color: theme.colorScheme.primaryContainer,
                            borderRadius: BorderRadius.circular(r.w(12)),
                          ),
                          child: Icon(
                            Icons.bluetooth,
                            size: r.icon(24),
                            color: theme.colorScheme.onPrimaryContainer,
                          ),
                        ),
                ),
                SizedBox(width: r.w(12)),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        device.displayName,
                        style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: r.h(2)),
                      Text(
                        device.id,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                          fontFamily: 'monospace',
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: r.h(6)),
                      Wrap(
                        spacing: r.w(8),
                        runSpacing: r.h(4),
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          SignalStrengthWidget(rssi: device.rssi),
                          ConnectionStatusChip(status: device.connectionStatus),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(width: r.w(8)),
                if (!isSelectionMode)
                  FilledButton.tonal(
                    onPressed: isConnected ? null : onConnect,
                    style: FilledButton.styleFrom(
                      padding: EdgeInsets.symmetric(horizontal: r.w(12), vertical: r.h(8)),
                      minimumSize: Size.zero,
                    ),
                    child: Text(isConnected ? 'Connected' : 'Connect'),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
