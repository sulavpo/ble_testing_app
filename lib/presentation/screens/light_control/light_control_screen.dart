import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/utils/responsive.dart';
import '../../../data/models/ble_device_model.dart';
import '../../blocs/device/device_bloc.dart';
import '../../blocs/characteristics/characteristics_bloc.dart';

class _LogEntry {
  final DateTime time;
  final String message;
  _LogEntry(this.message) : time = DateTime.now();
}

class HypUuid {
  static const service       = 'f0e3a80e-350e-090d-b34f-cf9ba8660e2e';
  static const onOff         = 'f084f92e-3c46-f188-e642-68ccadd2df6b';
  static const brightness    = 'f184f92e-3c46-f188-e642-68ccadd2df6b';
  static const rgb           = 'f284f92e-3c46-f188-e642-68ccadd2df6b';
  static const cct           = 'f384f92e-3c46-f188-e642-68ccadd2df6b';
}

class LightControlScreen extends StatefulWidget {
  const LightControlScreen({super.key});

  @override
  State<LightControlScreen> createState() => _LightControlScreenState();
}

class _LightControlScreenState extends State<LightControlScreen> {
  bool _lightOn = true;
  double _hue = 180;
  double _brightness = 75;
  double _cct = 4000;
  Color? _activePreset;

  late final DeviceBloc _deviceBloc;
  late final CharacteristicsBloc _charBloc;
  StreamSubscription<CharacteristicsState>? _notifSub;

  final List<_LogEntry> _logs = [];

  static const _presets = [
    Colors.red,
    Colors.orange,
    Colors.green,
    Colors.teal,
    Colors.blue,
    Colors.purple,
  ];

  @override
  void initState() {
    super.initState();
    _deviceBloc = context.read<DeviceBloc>();
    _charBloc = context.read<CharacteristicsBloc>();

    _notifSub = _charBloc.stream.listen(_onCharState);

  }

  void _onCharState(CharacteristicsState state) {
    if (!mounted) return;
    final onOffVal = state.getValue(HypUuid.onOff);
    final brightnessVal = state.getValue(HypUuid.brightness);
    final rgbVal = state.getValue(HypUuid.rgb);
    final cctVal = state.getValue(HypUuid.cct);

    setState(() {
      if (onOffVal != null && onOffVal.isNotEmpty) {
        final newOn = onOffVal[0] == 0x01;
        if (newOn != _lightOn) {
          _lightOn = newOn;
          _logs.insert(0, _LogEntry('Status received: Light ${newOn ? 'ON' : 'OFF'}'));
        }
      }
      if (brightnessVal != null && brightnessVal.isNotEmpty) {
        final newBr = brightnessVal[0].toDouble().clamp(0.0, 100.0);
        if ((newBr - _brightness).abs() > 0.5) {
          _brightness = newBr;
          _logs.insert(0, _LogEntry('Status received: Brightness ${newBr.round()}%'));
        }
      }
      if (rgbVal != null && rgbVal.length >= 2) {
        final deg = (rgbVal[1] << 8 | rgbVal[0]).toDouble().clamp(0.0, 360.0);
        if ((deg - _hue).abs() > 0.5) {
          _hue = deg;
          _activePreset = null;
          _logs.insert(0, _LogEntry('Status received: Hue ${deg.round()}°'));
        }
      }
      if (cctVal != null && cctVal.length >= 2) {
        final raw = (cctVal[1] << 8 | cctVal[0]).toDouble().clamp(0.0, 65535.0);
        final newCct = (raw / 65535.0 * (6000 - 2700) + 2700).clamp(2700.0, 6000.0);
        if ((newCct - _cct).abs() > 1) {
          _cct = newCct;
          _logs.insert(0, _LogEntry('Status received: CCT ${newCct.round()}K'));
        }
      }
      if (_logs.length > 20) _logs.length = 20;
    });
  }

  @override
  void dispose() {
    _notifSub?.cancel();
    _deviceBloc.add(DeviceDisconnectRequested());
    _charBloc.add(CharacteristicsReset());
    _deviceBloc.close();
    _charBloc.close();
    super.dispose();
  }

  String get _deviceId => _deviceBloc.state.device?.id ?? '';

  void _addLog(String message) {
    setState(() {
      _logs.insert(0, _LogEntry(message));
      if (_logs.length > 20) _logs.removeLast();
    });
  }

  void _write(String charUuid, List<int> bytes) {
    if (_charBloc.isClosed) return;
    _charBloc.add(
      CharacteristicWriteRequested(
        _deviceId,
        HypUuid.service,
        charUuid,
        bytes,
        withResponse: false,
      ),
    );
  }

  void _forceWrite(String charUuid, List<int> bytes) => _write(charUuid, bytes);

  void _sendOnOff(bool on) {
    setState(() => _lightOn = on);
    _write(HypUuid.onOff, [on ? 0x01 : 0x00]);
    _addLog('Light turned ${on ? 'ON' : 'OFF'}');
  }

  // Firmware: uint16_t deg = data[1] << 8 | data[0]  (little-endian, 0–360)
  List<int> _hueToBytes(double hue) {
    final deg = hue.round().clamp(0, 360);
    return [deg & 0xFF, (deg >> 8) & 0xFF];
  }

  // Firmware: uint16_t cct_temp = data[1] << 8 | data[0]  (little-endian, 0–65535)
  // Map 2700–6000 K → 0–65535
  List<int> _cctToBytes(double kelvin) {
    final raw = ((kelvin - 2700) / (6000 - 2700) * 65535).round().clamp(0, 65535);
    return [raw & 0xFF, (raw >> 8) & 0xFF];
  }

  void _sendPreset(Color color) {
    final hue = HSVColor.fromColor(color).hue;
    setState(() {
      _activePreset = color;
      _hue = hue;
    });
    _write(HypUuid.rgb, _hueToBytes(hue));
    _addLog('Preset color → hue ${hue.round()}°');
  }

  @override
  Widget build(BuildContext context) {
    final r = Responsive.of(context);
    final device = context.watch<DeviceBloc>().state.device;

    return BlocListener<DeviceBloc, DeviceState>(
      listener: (context, state) {
        if (state.connectionStatus == DeviceConnectionStatus.disconnected) {
          Navigator.popUntil(context, (route) => route.isFirst);
        }
      },
      child: Scaffold(
        backgroundColor: const Color(0xFF0A0A0A),
        appBar: AppBar(
          backgroundColor: const Color(0xFF0A0A0A),
          foregroundColor: Colors.white,
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                'BLE Connected',
                style: TextStyle(
                  fontSize: r.sp(12),
                  color: Colors.greenAccent,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          centerTitle: true,
          actions: [
            IconButton(
              icon: const Icon(Icons.bluetooth_disabled, color: Colors.redAccent),
              tooltip: 'Disconnect',
              onPressed: () => Navigator.popUntil(context, (route) => route.isFirst),
            ),
          ],
        ),
        body: ListView(
          padding: EdgeInsets.fromLTRB(r.w(16), 0, r.w(16), r.h(32)),
          children: [
            // Connected Device Card
            _SectionCard(
              label: 'CONNECTED DEVICE',
              child: Row(
                children: [
                  Container(
                    width: r.w(42),
                    height: r.w(42),
                    decoration: BoxDecoration(
                      color: Colors.blue.withAlpha(40),
                      borderRadius: BorderRadius.circular(r.w(10)),
                    ),
                    child: Icon(Icons.bluetooth_connected, color: Colors.blueAccent, size: r.icon(22)),
                  ),
                  SizedBox(width: r.w(12)),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          device?.displayName ?? 'Unknown',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: r.sp(15),
                          ),
                        ),
                        Text(
                          'ID: ${device?.id ?? '—'}',
                          style: TextStyle(color: Colors.grey, fontSize: r.sp(11), fontFamily: 'monospace'),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: r.w(8),
                        height: r.w(8),
                        decoration: const BoxDecoration(
                          color: Colors.greenAccent,
                          shape: BoxShape.circle,
                        ),
                      ),
                      SizedBox(width: r.w(4)),
                      Text('CONNECTED', style: TextStyle(color: Colors.greenAccent, fontSize: r.sp(10), fontWeight: FontWeight.bold)),
                    ],
                  ),
                ],
              ),
            ),

            SizedBox(height: r.h(12)),

            // Log Window
            _LogWindow(logs: _logs),

            SizedBox(height: r.h(12)),

            // Light Controls
            _SectionCard(
              label: 'LIGHT CONTROLS',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // HUE Slider
                  _SliderRow(
                    label: 'HUE (Color)',
                    valueLabel: '${_hue.round()}°',
                    slider: SliderTheme(
                      data: SliderThemeData(
                        trackHeight: r.h(12),
                        trackShape: _GradientTrackShape(
                          trackHeight: r.h(12),
                          colors: const [
                            Color(0xFFFF0000), Color(0xFFFFFF00),
                            Color(0xFF00FF00), Color(0xFF00FFFF),
                            Color(0xFF0000FF), Color(0xFFFF00FF),
                            Color(0xFFFF0000),
                          ],
                        ),
                        thumbShape: RoundSliderThumbShape(enabledThumbRadius: r.w(10)),
                        overlayShape: RoundSliderOverlayShape(overlayRadius: r.w(16)),
                        activeTrackColor: Colors.transparent,
                        inactiveTrackColor: Colors.transparent,
                        thumbColor: Colors.white,
                      ),
                      child: Slider(
                        value: _hue,
                        min: 0,
                        max: 360,
                        onChanged: (v) => setState(() { _hue = v; _activePreset = null; }),
                        onChangeEnd: (v) { setState(() { _hue = v; _activePreset = null; }); _forceWrite(HypUuid.rgb, _hueToBytes(v)); _addLog('Hue set to ${v.round()}°'); },
                      ),
                    ),
                  ),

                  SizedBox(height: r.h(16)),

                  // CCT Slider
                  _SliderRow(
                    label: 'CCT (Color Temperature)',
                    valueLabel: '',
                    slider: SliderTheme(
                      data: SliderThemeData(
                        trackHeight: r.h(12),
                        trackShape: _GradientTrackShape(
                          trackHeight: r.h(12),
                          colors: const [
                            Color(0xFFFF9329), // 2700K warm
                            Color(0xFFFFFFFF), // 4000K neutral
                            Color(0xFFCAE8FF), // 6000K cool
                          ],
                        ),
                        thumbShape: RoundSliderThumbShape(enabledThumbRadius: r.w(10)),
                        overlayShape: RoundSliderOverlayShape(overlayRadius: r.w(16)),
                        activeTrackColor: Colors.transparent,
                        inactiveTrackColor: Colors.transparent,
                        thumbColor: Colors.white,
                      ),
                      child: Slider(
                        value: _cct,
                        min: 2700,
                        max: 6000,
                        onChanged: (v) => setState(() => _cct = v),
                        onChangeEnd: (v) { setState(() => _cct = v); _forceWrite(HypUuid.cct, _cctToBytes(v)); _addLog('CCT set to ${v.round()}K'); },
                      ),
                    ),
                    bottomLabel: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Warm White\n2700K', style: TextStyle(color: Colors.grey, fontSize: r.sp(9)), textAlign: TextAlign.left),
                        Text('Neutral White\n4000K', style: TextStyle(color: Colors.grey, fontSize: r.sp(9)), textAlign: TextAlign.center),
                        Text('Cool White\n6000K', style: TextStyle(color: Colors.grey, fontSize: r.sp(9)), textAlign: TextAlign.right),
                      ],
                    ),
                  ),

                  SizedBox(height: r.h(16)),

                  // Brightness Slider
                  _SliderRow(
                    label: 'BRIGHTNESS',
                    valueLabel: '${_brightness.round()}%',
                    slider: SliderTheme(
                      data: SliderThemeData(
                        trackHeight: r.h(12),
                        thumbShape: RoundSliderThumbShape(enabledThumbRadius: r.w(10)),
                        overlayShape: RoundSliderOverlayShape(overlayRadius: r.w(16)),
                        activeTrackColor: Colors.white,
                        inactiveTrackColor: Colors.grey.shade800,
                        thumbColor: Colors.white,
                      ),
                      child: Slider(
                        value: _brightness,
                        min: 0,
                        max: 100,
                        onChanged: (v) => setState(() => _brightness = v),
                        onChangeEnd: (v) { setState(() => _brightness = v); _forceWrite(HypUuid.brightness, [v.round()]); _addLog('Brightness set to ${v.round()}%'); },
                      ),
                    ),
                    bottomLabel: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('0%\nDim', style: TextStyle(color: Colors.grey, fontSize: r.sp(9))),
                        Text('100%\nBright', style: TextStyle(color: Colors.grey, fontSize: r.sp(9)), textAlign: TextAlign.right),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: r.h(12)),

            // Random Color Presets
            _SectionCard(
              label: 'RANDOM COLOR PRESETS',
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: _presets.map((color) {
                  final isActive = _activePreset == color;
                  return GestureDetector(
                    onTap: () => _sendPreset(color),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 150),
                      width: r.w(44),
                      height: r.w(44),
                      decoration: BoxDecoration(
                        color: color,
                        shape: BoxShape.circle,
                        border: isActive
                            ? Border.all(color: Colors.white, width: 3)
                            : null,
                        boxShadow: isActive
                            ? [BoxShadow(color: color.withAlpha(150), blurRadius: 12, spreadRadius: 2)]
                            : null,
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),

            SizedBox(height: r.h(12)),

            // Light ON/OFF
            _SectionCard(
              label: 'LIGHT ON/OFF',
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _PowerButton(
                        label: 'OFF',
                        active: !_lightOn,
                        color: Colors.grey.shade700,
                        onTap: () => _sendOnOff(false),
                        r: r,
                      ),
                      SizedBox(width: r.w(16)),
                      _PowerButton(
                        label: 'POWER',
                        active: false,
                        color: Colors.grey.shade600,
                        onTap: () => _sendOnOff(!_lightOn),
                        r: r,
                      ),
                      SizedBox(width: r.w(16)),
                      Row(
                        children: [
                          Text('ON', style: TextStyle(color: Colors.white, fontSize: r.sp(13), fontWeight: FontWeight.bold)),
                          SizedBox(width: r.w(8)),
                          GestureDetector(
                            onTap: () => _sendOnOff(!_lightOn),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              width: r.w(52),
                              height: r.h(28),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(r.w(14)),
                                color: _lightOn ? Colors.greenAccent : Colors.grey.shade700,
                              ),
                              child: AnimatedAlign(
                                duration: const Duration(milliseconds: 200),
                                alignment: _lightOn ? Alignment.centerRight : Alignment.centerLeft,
                                child: Container(
                                  margin: EdgeInsets.all(r.w(3)),
                                  width: r.w(22),
                                  height: r.w(22),
                                  decoration: const BoxDecoration(
                                    color: Colors.white,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: r.h(8)),
                  Text(
                    'LIGHT STATUS: ${_lightOn ? 'ON' : 'OFF'}',
                    style: TextStyle(
                      color: _lightOn ? Colors.greenAccent : Colors.grey,
                      fontSize: r.sp(11),
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Reusable Widgets ──────────────────────────────────────────────────────────

class _SectionCard extends StatelessWidget {
  final String label;
  final Widget child;
  const _SectionCard({required this.label, required this.child});

  @override
  Widget build(BuildContext context) {
    final r = Responsive.of(context);
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(r.w(12)),
        border: Border.all(color: Colors.white12),
      ),
      padding: EdgeInsets.all(r.w(14)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              color: Colors.grey,
              fontSize: r.sp(10),
              fontWeight: FontWeight.bold,
              letterSpacing: 1.5,
            ),
          ),
          SizedBox(height: r.h(10)),
          child,
        ],
      ),
    );
  }
}

class _SliderRow extends StatelessWidget {
  final String label;
  final String valueLabel;
  final Widget slider;
  final Widget? bottomLabel;
  const _SliderRow({required this.label, required this.valueLabel, required this.slider, this.bottomLabel});

  @override
  Widget build(BuildContext context) {
    final r = Responsive.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: TextStyle(color: Colors.white70, fontSize: r.sp(12), fontWeight: FontWeight.w600)),
            if (valueLabel.isNotEmpty)
              Text(valueLabel, style: TextStyle(color: Colors.white, fontSize: r.sp(12), fontWeight: FontWeight.bold)),
          ],
        ),
        SizedBox(height: r.h(4)),
        slider,
        if (bottomLabel != null) ...[
          SizedBox(height: r.h(2)),
          bottomLabel!,
        ],
      ],
    );
  }
}

class _PowerButton extends StatelessWidget {
  final String label;
  final bool active;
  final Color color;
  final VoidCallback onTap;
  final Responsive r;
  const _PowerButton({required this.label, required this.active, required this.color, required this.onTap, required this.r});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: r.w(20), vertical: r.h(10)),
        decoration: BoxDecoration(
          color: active ? Colors.white24 : color,
          borderRadius: BorderRadius.circular(r.w(8)),
        ),
        child: Text(
          label,
          style: TextStyle(color: Colors.white, fontSize: r.sp(13), fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}

// ── Gradient Track Shape ──────────────────────────────────────────────────────

class _GradientTrackShape extends SliderTrackShape {
  final List<Color> colors;
  final double trackHeight;
  const _GradientTrackShape({required this.colors, required this.trackHeight});

  @override
  Rect getPreferredRect({
    required RenderBox parentBox,
    Offset offset = Offset.zero,
    required SliderThemeData sliderTheme,
    bool isEnabled = false,
    bool isDiscrete = false,
  }) {
    final double trackTop = offset.dy + (parentBox.size.height - trackHeight) / 2;
    return Rect.fromLTWH(offset.dx, trackTop, parentBox.size.width, trackHeight);
  }

  @override
  void paint(
    PaintingContext context,
    Offset offset, {
    required RenderBox parentBox,
    required SliderThemeData sliderTheme,
    required Animation<double> enableAnimation,
    required Offset thumbCenter,
    Offset? secondaryOffset,
    bool isEnabled = false,
    bool isDiscrete = false,
    required TextDirection textDirection,
  }) {
    final rect = getPreferredRect(parentBox: parentBox, offset: offset, sliderTheme: sliderTheme);
    final paint = Paint()
      ..shader = LinearGradient(colors: colors).createShader(rect);
    context.canvas.drawRRect(
      RRect.fromRectAndRadius(rect, const Radius.circular(6)),
      paint,
    );
  }
}

// ── Log Window ────────────────────────────────────────────────────────────────

class _LogWindow extends StatelessWidget {
  final List<_LogEntry> logs;
  const _LogWindow({required this.logs});

  @override
  Widget build(BuildContext context) {
    final r = Responsive.of(context);
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(r.w(12)),
        border: Border.all(color: Colors.white12),
      ),
      padding: EdgeInsets.all(r.w(14)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(width: r.w(4), height: r.h(14), color: Colors.blueAccent),
              SizedBox(width: r.w(8)),
              Text('LOG WINDOW', style: TextStyle(color: Colors.grey, fontSize: r.sp(10), fontWeight: FontWeight.bold, letterSpacing: 1.5)),
              const Spacer(),
              Text('OPERATION LOG', style: TextStyle(color: Colors.grey.shade600, fontSize: r.sp(9))),
            ],
          ),
          SizedBox(height: r.h(8)),
          Container(
            height: r.h(100),
            decoration: BoxDecoration(
              color: const Color(0xFF0D0D0D),
              borderRadius: BorderRadius.circular(r.w(6)),
            ),
            padding: EdgeInsets.all(r.w(8)),
            child: logs.isEmpty
                ? Text('Waiting for operations...', style: TextStyle(color: Colors.grey, fontSize: r.sp(11), fontStyle: FontStyle.italic))
                : ListView.builder(
                    itemCount: logs.length,
                    itemBuilder: (_, i) {
                      final entry = logs[i];
                      final ts = entry.time;
                      final time =
                          '[${ts.hour.toString().padLeft(2, '0')}:${ts.minute.toString().padLeft(2, '0')}:${ts.second.toString().padLeft(2, '0')} ${ts.hour < 12 ? 'AM' : 'PM'}]';
                      return Padding(
                        padding: EdgeInsets.only(bottom: r.h(2)),
                        child: Text(
                          '$time ${entry.message}',
                          style: TextStyle(
                            color: Colors.greenAccent,
                            fontSize: r.sp(10),
                            fontFamily: 'monospace',
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
