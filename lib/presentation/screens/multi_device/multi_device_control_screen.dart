import 'dart:async';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import '../../../core/di/injection.dart';
import '../../../data/models/ble_device_model.dart';
import '../../../data/models/ble_service_model.dart';
import '../../../data/repositories/ble_repository_impl.dart';
import '../../../services/ble_service.dart';
import '../../../services/ota_channel.dart';

// ── UUIDs (same as single-device screen) ────────────────────────────────────
class _HypUuid {
  static const service    = 'f0e3a80e-350e-090d-b34f-cf9ba8660e2e';
  static const onOff      = 'f084f92e-3c46-f188-e642-68ccadd2df6b';
  static const brightness = 'f184f92e-3c46-f188-e642-68ccadd2df6b';
  static const rgb        = 'f284f92e-3c46-f188-e642-68ccadd2df6b';
  static const cct        = 'f384f92e-3c46-f188-e642-68ccadd2df6b';
}

class _OtaUuid {
  static const service = 'efe3a80e-350e-099d-b34f-cf9b666ad12e';
  static const write   = 'ea84f92e-3c46-f188-e642-68ccadd2df6b';
}

// ── Per-device UI state ──────────────────────────────────────────────────────
enum _ConnState { connecting, connected, failed, disconnected }

class _DeviceState {
  final BleDeviceModel device;
  _ConnState conn;
  bool otaRunning;
  double otaProgress;
  String otaStatus;
  String? error;

  _DeviceState(this.device)
      : conn = _ConnState.disconnected,
        otaRunning = false,
        otaProgress = 0,
        otaStatus = '';
}


// ── Screen ───────────────────────────────────────────────────────────────────
class MultiDeviceControlScreen extends StatefulWidget {
  final List<BleDeviceModel> devices;
  const MultiDeviceControlScreen({super.key, required this.devices});

  @override
  State<MultiDeviceControlScreen> createState() => _MultiDeviceControlScreenState();
}

class _MultiDeviceControlScreenState extends State<MultiDeviceControlScreen> {
  late final BleRepositoryImpl _repo;
  late final List<_DeviceState> _deviceStates;
  final Map<String, StreamSubscription<DeviceConnectionUpdate>> _deviceSubs = {};
  double _brightness = 75;
  double _hue = 180;
  double _cct = 4000;

  bool get _anyOtaRunning => _deviceStates.any((s) => s.otaRunning);

  @override
  void initState() {
    super.initState();
    _repo = getIt<BleRepositoryImpl>();
    _deviceStates = widget.devices.map((d) => _DeviceState(d)).toList();
    _listenConnections();
    // Don't auto-connect — user taps Connect per device or "Connect All".
  }

  void _listenConnections() {
    // One subscription per device so each device's status is tracked independently.
    for (final ds in _deviceStates) {
      final sub = _repo.connectionStream
          .where((u) => u.deviceId == ds.device.id)
          .listen((update) {
        debugPrint('[MD] ${ds.device.id} → ${update.status}');
        if (!mounted) return;
        // During OTA the flutter_reactive_ble GATT is intentionally closed.
        // Ignore all status changes while OTA is running so "disconnected"
        // events don't clobber the OTA progress UI.
        if (ds.otaRunning) return;
        setState(() {
          switch (update.status) {
            case DeviceConnectionStatus.connected:
              ds.conn = _ConnState.connected;
            case DeviceConnectionStatus.connecting:
              ds.conn = _ConnState.connecting;
            case DeviceConnectionStatus.disconnected:
              ds.conn = _ConnState.disconnected;
            case DeviceConnectionStatus.error:
              ds.conn = _ConnState.failed;
            default:
              break;
          }
        });
        if (update.status == DeviceConnectionStatus.connected) {
          _repo.discoverServices(update.deviceId).catchError((e) {
            debugPrint('[MD] service discovery failed ${update.deviceId}: $e');
            return <BleServiceModel>[];
          });
        }
      });
      _deviceSubs[ds.device.id] = sub;
    }
  }

  void _connectAll() {
    for (final ds in _deviceStates) {
      if (ds.conn != _ConnState.connected && ds.conn != _ConnState.connecting) {
        _connectDevice(ds);
      }
    }
  }

  Future<void> _connectDevice(_DeviceState ds) async {
    if (ds.conn == _ConnState.connecting) return;
    if (!mounted) return;
    setState(() { ds.conn = _ConnState.connecting; ds.error = null; });

    // After 8 s with no connection, drop to failed so user can retry.
    Future.delayed(const Duration(seconds: 8), () {
      if (mounted && ds.conn == _ConnState.connecting) {
        setState(() { ds.conn = _ConnState.failed; ds.error = 'Timed out — tap Reconnect'; });
      }
    });

    try {
      await _repo.connectToDevice(ds.device.id);
    } catch (e) {
      if (mounted) setState(() { ds.conn = _ConnState.failed; ds.error = e.toString(); });
    }
  }

  @override
  void dispose() {
    for (final sub in _deviceSubs.values) {
      sub.cancel();
    }
    for (final ds in _deviceStates) {
      _repo.disconnectDevice(ds.device.id);
    }
    super.dispose();
  }

  // ── Universal light controls ─────────────────────────────────────────────
  void _writeAll(String charUuid, List<int> bytes) {
    for (final ds in _deviceStates) {
      if (ds.conn != _ConnState.connected) continue;
      _repo.writeCharacteristic(ds.device.id, _HypUuid.service, charUuid, bytes,
          withResponse: false);
    }
  }

  List<int> _hueToBytes(double hue) {
    final deg = hue.round().clamp(0, 360);
    return [deg & 0xFF, (deg >> 8) & 0xFF];
  }

  List<int> _cctToBytes(double kelvin) {
    final raw = ((kelvin - 2700) / (6000 - 2700) * 65535).round().clamp(0, 65535);
    return [raw & 0xFF, (raw >> 8) & 0xFF];
  }

  // ── OTA constants (same as single-device screen) ────────────────────────
  static const _otaBlockSize    = 8192;
  static const _otaChunkPayload = 504;
  static const _otaCmdBegin           = 0x01;
  static const _otaCmdMetadata        = 0x02;
  static const _otaCmdTransactionInfo = 0x03;
  static const _otaCmdVerify          = 0x09;
  static const _otaCmdApply           = 0x0A;
  static const _otaCmdRestart         = 0x0B;

  static List<int> _u16le(int v) => [v & 0xFF, (v >> 8) & 0xFF];
  static List<int> _u32le(int v) =>
      [v & 0xFF, (v >> 8) & 0xFF, (v >> 16) & 0xFF, (v >> 24) & 0xFF];

  // OTA all (or one) device sequentially via OtaPlugin's own GATT connections.
  // OtaPlugin opens a raw BluetoothGatt per device on its own HandlerThread —
  // fully isolated from flutter_reactive_ble. Device 1's firmware reboot cannot
  // disrupt device 2's OtaSession because they have separate GATT handles.
  Future<void> _otaAll({_DeviceState? only}) async {
    if (!mounted) return;
    // Capture context-dependent references synchronously before any await.
    final bundle = DefaultAssetBundle.of(context);

    // Collect all intended targets (connected OR connecting — include them all).
    final targets = _deviceStates.where((ds) =>
        !ds.otaRunning &&
        (ds.conn == _ConnState.connected || ds.conn == _ConnState.connecting) &&
        (only == null || ds == only)).toList();

    if (targets.isEmpty) return;

    // Mark all targets as running immediately so UI reflects intent.
    if (mounted) setState(() {
      for (final ds in targets) { ds.otaRunning = true; ds.otaProgress = 0; ds.otaStatus = 'Waiting to connect...'; }
    });

    // Wait up to 15 s for any still-connecting devices to finish connecting.
    final connectDeadline = DateTime.now().add(const Duration(seconds: 15));
    while (targets.any((ds) => ds.conn == _ConnState.connecting) && DateTime.now().isBefore(connectDeadline)) {
      await Future.delayed(const Duration(milliseconds: 300));
    }
    // Remove any that never connected.
    targets.removeWhere((ds) {
      if (ds.conn != _ConnState.connected) {
        if (mounted) setState(() { ds.otaStatus = 'Failed: not connected'; ds.otaRunning = false; });
        return true;
      }
      return false;
    });

    if (targets.isEmpty) return;

    // Load firmware + SHA once.
    final Uint8List fwBytes;
    final List<int> sha;
    try {
      final data = await bundle.load('assets/HYP-LT-HT.bin');
      fwBytes = data.buffer.asUint8List();
      sha = await _computeSha256(fwBytes);
    } catch (e) {
      if (mounted) setState(() { for (final ds in targets) { ds.otaStatus = 'Failed: $e'; } });
      return;
    }

    if (mounted) setState(() {
      for (final ds in targets) { ds.otaRunning = true; ds.otaProgress = 0; ds.otaStatus = 'Starting...'; }
    });

    // Step 1: Disconnect all target devices from flutter_reactive_ble.
    // This frees up GATT handles so OtaPlugin can open its own connections.
    for (final ds in targets) {
      await _repo.disconnectDevice(ds.device.id);
    }
    await Future.delayed(const Duration(milliseconds: 1500));

    // Step 2: OTA each device sequentially.
    // Connect via OtaPlugin just before each device's OTA — this avoids
    // holding an idle GATT connection open for minutes while another device
    // is transferring (Android can drop idle GATT connections).
    final List<OtaDeviceChannel> openChannels = [];
    for (int i = 0; i < targets.length; i++) {
      final ds = targets[i];

      // Connect this device via OtaPlugin's own GATT (isolated from flutter_reactive_ble).
      if (mounted) setState(() { ds.otaStatus = 'Connecting (OTA)...'; });
      OtaDeviceChannel? ch;
      try {
        await OtaDeviceChannel.register(ds.device.id);
        ch = OtaDeviceChannel(
          mac: ds.device.id,
          serviceUuid: _OtaUuid.service,
          charUuid: _OtaUuid.write,
        );
        await ch.connect();
        openChannels.add(ch);
        if (mounted) setState(() { ds.otaStatus = 'Connected (OTA)'; });
      } catch (e) {
        debugPrint('[OTA] ${ds.device.displayName} connect failed: $e');
        if (mounted) setState(() { ds.otaStatus = 'Failed: $e'; ds.otaRunning = false; });
        continue;
      }

      await _otaDevice(ds, fwBytes, sha, ch);

      // Disconnect this device's OtaPlugin channel now that OTA is done.
      // The RESTART command reboots the device so the channel is already dead.
      try { await ch.disconnect(); } catch (_) {}
      openChannels.remove(ch);

      // Let reboot settle before connecting the next device.
      if (i < targets.length - 1) {
        if (mounted) setState(() { targets[i + 1].otaStatus = 'Waiting for reboot...'; });
        await Future.delayed(const Duration(seconds: 5));
      }
    }

    // Reconnect all devices via flutter_reactive_ble for normal controls.
    for (final ds in targets) {
      if (mounted) setState(() { ds.conn = _ConnState.disconnected; ds.otaRunning = false; ds.otaStatus = 'Reconnecting...'; });
      _connectDevice(ds);
    }
  }

  Future<void> _otaDevice(_DeviceState ds, Uint8List fwBytes, List<int> sha, OtaDeviceChannel ch) async {
    void setStatus(String s, {double? progress}) {
      if (!mounted) return;
      setState(() { ds.otaStatus = s; if (progress != null) ds.otaProgress = progress; });
    }

    try {
      final fwSize  = fwBytes.length;
      final fwMajor = 1, fwMinor = 0, fwPatch = 1;
      final fwVer   = (fwMajor << 11) | (fwMinor << 6) | fwPatch;
      final totalBlocks = (fwSize + _otaBlockSize - 1) ~/ _otaBlockSize;

      // 1. BEGIN
      setStatus('BEGIN...');
      await ch.write([_otaCmdBegin]);

      // 2. METADATA
      setStatus('METADATA...');
      await ch.write([_otaCmdMetadata, ..._u32le(fwVer), ..._u32le(fwSize), ...sha]);

      // 3. TRANSACTION INFO
      setStatus('Sending transaction info...');
      await ch.write([_otaCmdTransactionInfo, ..._u32le(totalBlocks), ..._u32le(_otaBlockSize), ..._u16le(_otaChunkPayload)]);

      // 4. Blocks — use writeBlock() which runs entirely on the native HandlerThread.
      for (int blk = 0; blk < totalBlocks; blk++) {
        if (!mounted) break;
        final blkOffset = blk * _otaBlockSize;
        final blkEnd    = (blkOffset + _otaBlockSize).clamp(0, fwSize);
        final blkData   = fwBytes.sublist(blkOffset, blkEnd);
        final blkSize   = blkData.length;
        final chunkCount = (blkSize + _otaChunkPayload - 1) ~/ _otaChunkPayload;

        setStatus('Block ${blk+1}/$totalBlocks...', progress: blk / totalBlocks);
        await ch.writeBlock(
          blockIndex: blk,
          chunkCount: chunkCount,
          chunkPayload: _otaChunkPayload,
          blockData: blkData,
        );
        setStatus('Block ${blk+1}/$totalBlocks — ${((blk+1) / totalBlocks * 100).toStringAsFixed(1)}%',
            progress: (blk + 1) / totalBlocks);
      }

      // 5. VERIFY → APPLY → RESTART
      setStatus('Verifying...');
      await ch.write([_otaCmdVerify]);
      setStatus('Applying...');
      await ch.write([_otaCmdApply]);
      await ch.write([_otaCmdRestart]);
      setStatus('Complete — rebooting', progress: 1.0);

    } catch (e) {
      setStatus('Failed: $e');
      debugPrint('[OTA] ${ds.device.displayName} FAILED: $e');
    }
    // otaRunning stays true until _otaAll finishes and reconnects
  }

  static Future<List<int>> _computeSha256(Uint8List msg) async {
    return await Future(() => _sha256Sync(msg));
  }

  static List<int> _sha256Sync(Uint8List msg) {
    final h = <int>[0x6a09e667,0xbb67ae85,0x3c6ef372,0xa54ff53a,0x510e527f,0x9b05688c,0x1f83d9ab,0x5be0cd19];
    final k = <int>[
      0x428a2f98,0x71374491,0xb5c0fbcf,0xe9b5dba5,0x3956c25b,0x59f111f1,0x923f82a4,0xab1c5ed5,
      0xd807aa98,0x12835b01,0x243185be,0x550c7dc3,0x72be5d74,0x80deb1fe,0x9bdc06a7,0xc19bf174,
      0xe49b69c1,0xefbe4786,0x0fc19dc6,0x240ca1cc,0x2de92c6f,0x4a7484aa,0x5cb0a9dc,0x76f988da,
      0x983e5152,0xa831c66d,0xb00327c8,0xbf597fc7,0xc6e00bf3,0xd5a79147,0x06ca6351,0x14292967,
      0x27b70a85,0x2e1b2138,0x4d2c6dfc,0x53380d13,0x650a7354,0x766a0abb,0x81c2c92e,0x92722c85,
      0xa2bfe8a1,0xa81a664b,0xc24b8b70,0xc76c51a3,0xd192e819,0xd6990624,0xf40e3585,0x106aa070,
      0x19a4c116,0x1e376c08,0x2748774c,0x34b0bcb5,0x391c0cb3,0x4ed8aa4a,0x5b9cca4f,0x682e6ff3,
      0x748f82ee,0x78a5636f,0x84c87814,0x8cc70208,0x90befffa,0xa4506ceb,0xbef9a3f7,0xc67178f2,
    ];
    final bitLen = msg.length * 8;
    final paddedLen = ((msg.length + 9 + 63) ~/ 64) * 64;
    final padded = Uint8List(paddedLen);
    padded.setAll(0, msg);
    padded[msg.length] = 0x80;
    for (int i = 0; i < 8; i++) { padded[paddedLen - 8 + i] = (bitLen >> ((7 - i) * 8)) & 0xFF; }

    int rotr(int x, int n) => (((x & 0xFFFFFFFF) >> n) | ((x & 0xFFFFFFFF) << (32 - n))) & 0xFFFFFFFF;
    int shr(int x, int n)  => (x & 0xFFFFFFFF) >> n;

    for (int offset = 0; offset < padded.length; offset += 64) {
      final w = List<int>.filled(64, 0);
      for (int i = 0; i < 16; i++) {
        w[i] = (padded[offset+i*4]<<24)|(padded[offset+i*4+1]<<16)|(padded[offset+i*4+2]<<8)|padded[offset+i*4+3];
      }
      for (int i = 16; i < 64; i++) {
        final s0 = rotr(w[i-15],7)^rotr(w[i-15],18)^shr(w[i-15],3);
        final s1 = rotr(w[i-2],17)^rotr(w[i-2],19)^shr(w[i-2],10);
        w[i] = (w[i-16]+s0+w[i-7]+s1) & 0xFFFFFFFF;
      }
      int a=h[0],b=h[1],c=h[2],d=h[3],e=h[4],f=h[5],g=h[6],hh=h[7];
      for (int i = 0; i < 64; i++) {
        final s1 = rotr(e,6)^rotr(e,11)^rotr(e,25);
        final ch = (e&f)^((~e)&g);
        final temp1 = (hh+s1+ch+k[i]+w[i]) & 0xFFFFFFFF;
        final s0 = rotr(a,2)^rotr(a,13)^rotr(a,22);
        final maj = (a&b)^(a&c)^(b&c);
        final temp2 = (s0+maj) & 0xFFFFFFFF;
        hh=g; g=f; f=e; e=(d+temp1)&0xFFFFFFFF;
        d=c; c=b; b=a; a=(temp1+temp2)&0xFFFFFFFF;
      }
      h[0]=(h[0]+a)&0xFFFFFFFF; h[1]=(h[1]+b)&0xFFFFFFFF;
      h[2]=(h[2]+c)&0xFFFFFFFF; h[3]=(h[3]+d)&0xFFFFFFFF;
      h[4]=(h[4]+e)&0xFFFFFFFF; h[5]=(h[5]+f)&0xFFFFFFFF;
      h[6]=(h[6]+g)&0xFFFFFFFF; h[7]=(h[7]+hh)&0xFFFFFFFF;
    }
    final out = <int>[];
    for (final v in h) { for (int i = 3; i >= 0; i--) { out.add((v>>(i*8))&0xFF); } }
    return out;
  }

  // ── Build ────────────────────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    final connectedCount = _deviceStates.where((s) => s.conn == _ConnState.connected).length;

    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0A0A0A),
        foregroundColor: Colors.white,
        title: Text(
          '${widget.devices.length} Devices — $connectedCount connected',
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.bluetooth_disabled, color: Colors.redAccent),
            tooltip: 'Disconnect all',
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 32),
        children: [
          const SizedBox(height: 12),
          // ── Device cards ──────────────────────────────────────────────
          ..._deviceStates.map((ds) => _DeviceCard(
            ds: ds,
            onConnect: () => _connectDevice(ds),
            onOta: () {
              if (!ds.otaRunning && ds.conn == _ConnState.connected) _otaAll(only: ds);
            },
          )),

          const SizedBox(height: 12),

          // ── Connect All / OTA All buttons ─────────────────────────────
          if (connectedCount < widget.devices.length)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: FilledButton.icon(
                onPressed: _connectAll,
                icon: const Icon(Icons.bluetooth_searching),
                label: Text('Connect All (${widget.devices.length - connectedCount} pending)'),
                style: FilledButton.styleFrom(
                  backgroundColor: Colors.orangeAccent.shade700,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
              ),
            ),
          FilledButton.icon(
            onPressed: _anyOtaRunning || connectedCount == 0 ? null : _otaAll,
            icon: _anyOtaRunning
                ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                : const Icon(Icons.system_update_alt),
            label: Text(_anyOtaRunning ? 'OTA Running...' : 'OTA All Devices'),
            style: FilledButton.styleFrom(
              backgroundColor: Colors.blueAccent,
              disabledBackgroundColor: Colors.blueAccent.withAlpha(80),
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
          ),

          const SizedBox(height: 24),

          // ── Universal controls ────────────────────────────────────────
          _SectionCard(
            label: 'UNIVERSAL CONTROLS',
            child: Column(
              children: [
                // On/Off
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _ControlChip(
                      label: 'All OFF',
                      icon: Icons.power_settings_new,
                      color: Colors.grey.shade700,
                      onTap: () => _writeAll(_HypUuid.onOff, [0x00]),
                    ),
                    const SizedBox(width: 12),
                    _ControlChip(
                      label: 'All ON',
                      icon: Icons.power_settings_new,
                      color: Colors.greenAccent.shade700,
                      onTap: () => _writeAll(_HypUuid.onOff, [0x01]),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                // Brightness
                _UniversalSlider(
                  label: 'BRIGHTNESS',
                  value: _brightness,
                  min: 0, max: 100,
                  valueLabel: '${_brightness.round()}%',
                  activeColor: Colors.white,
                  onChangeEnd: (v) {
                    setState(() => _brightness = v);
                    _writeAll(_HypUuid.brightness, [v.round()]);
                  },
                ),
                const SizedBox(height: 12),
                // Hue
                _UniversalSlider(
                  label: 'HUE',
                  value: _hue,
                  min: 0, max: 360,
                  valueLabel: '${_hue.round()}°',
                  activeColor: HSVColor.fromAHSV(1, _hue, 1, 1).toColor(),
                  onChangeEnd: (v) {
                    setState(() => _hue = v);
                    _writeAll(_HypUuid.rgb, _hueToBytes(v));
                  },
                ),
                const SizedBox(height: 12),
                // CCT
                _UniversalSlider(
                  label: 'CCT',
                  value: _cct,
                  min: 2700, max: 6000,
                  valueLabel: '${_cct.round()}K',
                  activeColor: Colors.orangeAccent,
                  onChangeEnd: (v) {
                    setState(() => _cct = v);
                    _writeAll(_HypUuid.cct, _cctToBytes(v));
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Device card widget ───────────────────────────────────────────────────────
class _DeviceCard extends StatelessWidget {
  final _DeviceState ds;
  final VoidCallback onConnect;
  final VoidCallback onOta;
  const _DeviceCard({required this.ds, required this.onConnect, required this.onOta});

  Color get _connColor {
    switch (ds.conn) {
      case _ConnState.connected: return Colors.greenAccent;
      case _ConnState.connecting: return Colors.orangeAccent;
      case _ConnState.failed: return Colors.redAccent;
      case _ConnState.disconnected: return Colors.grey;
    }
  }

  String get _connLabel {
    switch (ds.conn) {
      case _ConnState.connected: return 'CONNECTED';
      case _ConnState.connecting: return 'CONNECTING...';
      case _ConnState.failed: return 'FAILED';
      case _ConnState.disconnected: return 'DISCONNECTED';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white12),
      ),
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 8, height: 8,
                decoration: BoxDecoration(color: _connColor, shape: BoxShape.circle),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  ds.device.displayName,
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
                ),
              ),
              Text(_connLabel, style: TextStyle(color: _connColor, fontSize: 10, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 4),
          Text(ds.device.id,
              style: const TextStyle(color: Colors.grey, fontSize: 10, fontFamily: 'monospace')),
          if (ds.otaRunning || ds.otaProgress > 0) ...[
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: ds.otaProgress,
                minHeight: 6,
                backgroundColor: Colors.white12,
                valueColor: AlwaysStoppedAnimation(
                  ds.otaProgress >= 1.0 ? Colors.greenAccent : Colors.blueAccent,
                ),
              ),
            ),
            const SizedBox(height: 4),
            Text(ds.otaStatus, style: const TextStyle(color: Colors.white60, fontSize: 10)),
          ],
          const SizedBox(height: 8),
          Row(
            children: [
              if (ds.conn == _ConnState.disconnected || ds.conn == _ConnState.failed) ...[
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: onConnect,
                    icon: const Icon(Icons.bluetooth_searching, size: 14),
                    label: Text(
                      ds.conn == _ConnState.failed ? 'Reconnect' : 'Connect',
                      style: const TextStyle(fontSize: 12),
                    ),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.orangeAccent,
                      side: const BorderSide(color: Colors.orangeAccent),
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      minimumSize: Size.zero,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
              ],
              Expanded(
                child: FilledButton.tonal(
                  onPressed: ds.conn == _ConnState.connected && !ds.otaRunning ? onOta : null,
                  style: FilledButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    minimumSize: Size.zero,
                  ),
                  child: Text(ds.otaRunning ? 'OTA Running...' : 'OTA This Device',
                      style: const TextStyle(fontSize: 12)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ── Helpers ──────────────────────────────────────────────────────────────────
class _SectionCard extends StatelessWidget {
  final String label;
  final Widget child;
  const _SectionCard({required this.label, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white12),
      ),
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1.5)),
          const SizedBox(height: 10),
          child,
        ],
      ),
    );
  }
}

class _ControlChip extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;
  const _ControlChip({required this.label, required this.icon, required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(8)),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: Colors.white, size: 16),
            const SizedBox(width: 6),
            Text(label, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}

class _UniversalSlider extends StatelessWidget {
  final String label;
  final double value;
  final double min;
  final double max;
  final String valueLabel;
  final Color activeColor;
  final ValueChanged<double> onChangeEnd;
  const _UniversalSlider({
    required this.label, required this.value, required this.min,
    required this.max, required this.valueLabel, required this.activeColor,
    required this.onChangeEnd,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: const TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.w600)),
            Text(valueLabel, style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
          ],
        ),
        SliderTheme(
          data: SliderThemeData(
            activeTrackColor: activeColor,
            inactiveTrackColor: Colors.white12,
            thumbColor: Colors.white,
            trackHeight: 8,
          ),
          child: Slider(value: value, min: min, max: max, onChangeEnd: onChangeEnd, onChanged: (_) {}),
        ),
      ],
    );
  }
}
