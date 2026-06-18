import 'package:flutter/material.dart';
import '../../../data/models/ble_service_model.dart';
import '../../../core/utils/ble_utils.dart';
import '../../../core/utils/responsive.dart';
import '../../../presentation/blocs/characteristics/characteristics_bloc.dart';

class CharacteristicCard extends StatefulWidget {
  final BleCharacteristicModel characteristic;
  final CharacteristicsState state;
  final String deviceId;
  final void Function(String charUuid) onRead;
  final void Function(String charUuid, List<int> value, bool withResponse) onWrite;
  final void Function(String charUuid) onSubscribe;
  final void Function(String charUuid) onUnsubscribe;

  const CharacteristicCard({
    super.key,
    required this.characteristic,
    required this.state,
    required this.deviceId,
    required this.onRead,
    required this.onWrite,
    required this.onSubscribe,
    required this.onUnsubscribe,
  });

  @override
  State<CharacteristicCard> createState() => _CharacteristicCardState();
}

class _CharacteristicCardState extends State<CharacteristicCard> {
  bool _expanded = false;
  String _displayMode = 'hex';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final r = Responsive.of(context);
    final char = widget.characteristic;
    final value = widget.state.getValue(char.uuid);
    final isSubscribed = widget.state.isSubscribed(char.uuid);
    final result = widget.state.operationResults[char.uuid];
    final isLoading = result?.status == CharacteristicOperationStatus.loading;

    return Card(
      margin: EdgeInsets.symmetric(vertical: r.h(4)),
      child: Column(
        children: [
          InkWell(
            onTap: () => setState(() => _expanded = !_expanded),
            borderRadius: BorderRadius.circular(r.w(16)),
            child: Padding(
              padding: EdgeInsets.all(r.w(12)),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Flexible(
                              child: Text(
                                BleUtils.shortUuid(char.uuid),
                                style: theme.textTheme.titleSmall?.copyWith(
                                  fontFamily: 'monospace',
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            if (isSubscribed) ...[
                              SizedBox(width: r.w(6)),
                              Container(
                                padding: EdgeInsets.symmetric(horizontal: r.w(6), vertical: r.h(2)),
                                decoration: BoxDecoration(
                                  color: Colors.green.withAlpha(30),
                                  borderRadius: BorderRadius.circular(r.w(8)),
                                  border: Border.all(color: Colors.green.withAlpha(100)),
                                ),
                                child: Text('LIVE',
                                    style: TextStyle(fontSize: r.sp(10), color: Colors.green, fontWeight: FontWeight.bold)),
                              ),
                            ],
                          ],
                        ),
                        SizedBox(height: r.h(4)),
                        Wrap(
                          spacing: r.w(4),
                          runSpacing: r.h(4),
                          children: char.propertiesList.map((p) => _PropertyChip(label: p)).toList(),
                        ),
                      ],
                    ),
                  ),
                  if (isLoading)
                    SizedBox(width: r.w(24), height: r.w(24), child: const CircularProgressIndicator(strokeWidth: 2))
                  else
                    Icon(_expanded ? Icons.expand_less : Icons.expand_more),
                ],
              ),
            ),
          ),
          if (_expanded) ...[
            const Divider(height: 1),
            Padding(
              padding: EdgeInsets.all(r.w(12)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('UUID', style: theme.textTheme.labelSmall),
                  SelectableText(
                    char.uuid,
                    style: TextStyle(fontFamily: 'monospace', fontSize: r.sp(12)),
                  ),
                  if (value != null) ...[
                    SizedBox(height: r.h(8)),
                    Row(
                      children: [
                        Text('Value', style: theme.textTheme.labelSmall),
                        const Spacer(),
                        SegmentedButton<String>(
                          segments: [
                            ButtonSegment(value: 'hex', label: Text('HEX', style: TextStyle(fontSize: r.sp(11)))),
                            ButtonSegment(value: 'ascii', label: Text('ASCII', style: TextStyle(fontSize: r.sp(11)))),
                            ButtonSegment(value: 'utf8', label: Text('UTF-8', style: TextStyle(fontSize: r.sp(11)))),
                          ],
                          selected: {_displayMode},
                          onSelectionChanged: (s) => setState(() => _displayMode = s.first),
                          style: const ButtonStyle(
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            visualDensity: VisualDensity.compact,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: r.h(4)),
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(r.w(8)),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.surfaceContainerHighest,
                        borderRadius: BorderRadius.circular(r.w(8)),
                      ),
                      child: SelectableText(
                        _formatValue(value),
                        style: TextStyle(fontFamily: 'monospace', fontSize: r.sp(12)),
                      ),
                    ),
                  ],
                  if (result?.status == CharacteristicOperationStatus.failure)
                    Padding(
                      padding: EdgeInsets.only(top: r.h(8)),
                      child: Text(result!.error ?? 'Operation failed',
                          style: TextStyle(color: theme.colorScheme.error, fontSize: r.sp(12))),
                    ),
                  SizedBox(height: r.h(12)),
                  Wrap(
                    spacing: r.w(8),
                    runSpacing: r.h(8),
                    children: [
                      if (char.canRead)
                        FilledButton.tonal(
                          onPressed: isLoading ? null : () => widget.onRead(char.uuid),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [Icon(Icons.download, size: r.icon(16)), SizedBox(width: r.w(4)), const Text('Read')],
                          ),
                        ),
                      if (char.canWrite || char.canWriteWithoutResponse)
                        FilledButton.tonal(
                          onPressed: isLoading ? null : () => _showWriteDialog(context, char),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [Icon(Icons.upload, size: r.icon(16)), SizedBox(width: r.w(4)), const Text('Write')],
                          ),
                        ),
                      if (char.canNotify || char.canIndicate)
                        isSubscribed
                            ? OutlinedButton(
                                onPressed: () => widget.onUnsubscribe(char.uuid),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [Icon(Icons.notifications_off, size: r.icon(16)), SizedBox(width: r.w(4)), const Text('Unsubscribe')],
                                ),
                              )
                            : FilledButton(
                                onPressed: () => widget.onSubscribe(char.uuid),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [Icon(Icons.notifications_active, size: r.icon(16)), SizedBox(width: r.w(4)), const Text('Subscribe')],
                                ),
                              ),
                    ],
                  ),
                  if (isSubscribed) ...[
                    SizedBox(height: r.h(12)),
                    _NotificationLog(notifications: widget.state.getNotifications(char.uuid)),
                  ],
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  String _formatValue(List<int> value) {
    switch (_displayMode) {
      case 'ascii':
        return BleUtils.bytesToAscii(value);
      case 'utf8':
        return BleUtils.bytesToUtf8(value);
      default:
        return BleUtils.bytesToHex(value);
    }
  }

  void _showWriteDialog(BuildContext context, BleCharacteristicModel char) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => _WriteBottomSheet(
        characteristic: char,
        onWrite: (value, withResponse) => widget.onWrite(char.uuid, value, withResponse),
      ),
    );
  }
}

class _PropertyChip extends StatelessWidget {
  final String label;
  const _PropertyChip({required this.label});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final r = Responsive.of(context);
    return Container(
      padding: EdgeInsets.symmetric(horizontal: r.w(8), vertical: r.h(2)),
      decoration: BoxDecoration(
        color: theme.colorScheme.secondaryContainer,
        borderRadius: BorderRadius.circular(r.w(8)),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: r.sp(10),
          color: theme.colorScheme.onSecondaryContainer,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _NotificationLog extends StatelessWidget {
  final List<CharacteristicNotification> notifications;
  const _NotificationLog({required this.notifications});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final r = Responsive.of(context);
    if (notifications.isEmpty) {
      return Text('Waiting for notifications...', style: TextStyle(fontStyle: FontStyle.italic, fontSize: r.sp(12)));
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Notification Log', style: theme.textTheme.labelSmall),
        SizedBox(height: r.h(4)),
        ...notifications.take(10).map((n) => Padding(
              padding: EdgeInsets.only(bottom: r.h(4)),
              child: Row(
                children: [
                  Text(
                    '${n.timestamp.hour.toString().padLeft(2, '0')}:${n.timestamp.minute.toString().padLeft(2, '0')}:${n.timestamp.second.toString().padLeft(2, '0')}',
                    style: TextStyle(fontSize: r.sp(10), color: Colors.grey, fontFamily: 'monospace'),
                  ),
                  SizedBox(width: r.w(8)),
                  Expanded(
                    child: Text(
                      BleUtils.bytesToHex(n.value),
                      style: TextStyle(fontFamily: 'monospace', fontSize: r.sp(11)),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            )),
      ],
    );
  }
}

class _WriteBottomSheet extends StatefulWidget {
  final BleCharacteristicModel characteristic;
  final void Function(List<int> value, bool withResponse) onWrite;

  const _WriteBottomSheet({required this.characteristic, required this.onWrite});

  @override
  State<_WriteBottomSheet> createState() => _WriteBottomSheetState();
}

class _WriteBottomSheetState extends State<_WriteBottomSheet> {
  final _controller = TextEditingController();
  bool _hexMode = false;
  bool _withResponse = true;
  String? _error;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final r = Responsive.of(context);
    return Padding(
      padding: EdgeInsets.only(
        left: r.w(24), right: r.w(24), top: r.h(24),
        bottom: MediaQuery.of(context).viewInsets.bottom + r.h(24),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text('Write Characteristic', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
              const Spacer(),
              IconButton(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.close)),
            ],
          ),
          SizedBox(height: r.h(4)),
          Text(BleUtils.shortUuid(widget.characteristic.uuid),
              style: TextStyle(fontFamily: 'monospace', fontSize: r.sp(12), color: Colors.grey)),
          SizedBox(height: r.h(16)),
          Row(
            children: [
              const Text('Hex Mode'),
              const Spacer(),
              Switch(value: _hexMode, onChanged: (v) => setState(() { _hexMode = v; _controller.clear(); _error = null; })),
            ],
          ),
          SizedBox(height: r.h(8)),
          TextField(
            controller: _controller,
            decoration: InputDecoration(
              labelText: _hexMode ? 'Hex value (e.g. 01 FF A0)' : 'Text value',
              errorText: _error,
              hintText: _hexMode ? 'FF 00 01' : 'Enter text...',
            ),
            maxLines: 3,
          ),
          SizedBox(height: r.h(8)),
          if (widget.characteristic.canWrite && widget.characteristic.canWriteWithoutResponse)
            Row(
              children: [
                const Text('With Response'),
                const Spacer(),
                Switch(value: _withResponse, onChanged: (v) => setState(() => _withResponse = v)),
              ],
            ),
          SizedBox(height: r.h(16)),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
              SizedBox(width: r.w(8)),
              FilledButton(
                onPressed: _submit,
                child: const Text('Write'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _submit() {
    List<int> bytes;
    try {
      if (_hexMode) {
        bytes = BleUtils.hexStringToBytes(_controller.text);
        if (bytes.isEmpty) throw Exception('Invalid hex');
      } else {
        bytes = _controller.text.codeUnits;
        if (bytes.isEmpty) throw Exception('Empty value');
      }
    } catch (_) {
      setState(() => _error = 'Invalid input');
      return;
    }
    widget.onWrite(bytes, _withResponse);
    Navigator.pop(context);
  }
}
