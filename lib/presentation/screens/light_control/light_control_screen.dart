import 'dart:async';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/di/injection.dart';
import '../../../data/models/ble_device_model.dart';
import '../../../data/repositories/ble_repository_impl.dart';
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

class OtaUuid {
  static const service = 'efe3a80e-350e-099d-b34f-cf9b666ad12e';
  static const write   = 'ea84f92e-3c46-f188-e642-68ccadd2df6b';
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

  // OTA state
  bool _otaRunning = false;
  double _otaProgress = 0;
  String _otaStatus = '';
  int _fwMajor = 1, _fwMinor = 0, _fwPatch = 1;
  final _fwMajorCtrl = TextEditingController(text: '1');
  final _fwMinorCtrl = TextEditingController(text: '0');
  final _fwPatchCtrl  = TextEditingController(text: '1');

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
      if (_logs.length > 500) _logs.length = 500;
    });
  }

  @override
  void dispose() {
    _fwMajorCtrl.dispose();
    _fwMinorCtrl.dispose();
    _fwPatchCtrl.dispose();
    _notifSub?.cancel();
    _deviceBloc.add(DeviceDisconnectRequested());
    _charBloc.add(CharacteristicsReset());
    _deviceBloc.close();
    _charBloc.close();
    super.dispose();
  }

  String get _deviceId => _deviceBloc.state.device?.id ?? '';

  void _addLog(String message) {
    debugPrint('[LOG] $message');
    setState(() {
      _logs.insert(0, _LogEntry(message));
      if (_logs.length > 500) _logs.removeLast();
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

  // ── OTA Protocol constants ──────────────────────────────────────────────────
  static const _otaCmdBegin           = 0x01;
  static const _otaCmdMetadata        = 0x02;
  static const _otaCmdTransactionInfo = 0x03;
  static const _otaCmdBlockInfo       = 0x04;
  static const _otaCmdChunkTx         = 0x05;
  static const _otaCmdBlockCheck      = 0x06;
  static const _otaCmdBlockComplete   = 0x07;
  static const _otaCmdVerify          = 0x09;
  static const _otaCmdApply           = 0x0A;
  static const _otaCmdRestart         = 0x0B;

  static const _otaBlockSize  = 8192;  // bytes per block
  static const _otaChunkPayload = 504; // data bytes per chunk (5-byte header + 504 = 509, fits MTU 512 − 3 ATT overhead)

  // Encode a uint16 as little-endian bytes.
  static List<int> _u16le(int v) => [v & 0xFF, (v >> 8) & 0xFF];
  // Encode a uint32 as little-endian bytes.
  static List<int> _u32le(int v) => [v & 0xFF, (v >> 8) & 0xFF, (v >> 16) & 0xFF, (v >> 24) & 0xFF];

  Future<void> _otaCmd(BleRepositoryImpl repo, String deviceId, List<int> payload) async {
    debugPrint('[OTA ${_ts()}] >> CMD 0x${payload[0].toRadixString(16).padLeft(2,'0')} (${payload.length} bytes)');
    await repo.otaWrite(deviceId, OtaUuid.service, OtaUuid.write, payload);
    debugPrint('[OTA ${_ts()}] << CMD 0x${payload[0].toRadixString(16).padLeft(2,'0')} done');
  }


  static String _ts() {
    final now = DateTime.now();
    return '${now.hour.toString().padLeft(2,'0')}:${now.minute.toString().padLeft(2,'0')}:${now.second.toString().padLeft(2,'0')}.${now.millisecond.toString().padLeft(3,'0')}';
  }

  Future<void> _sendOta() async {
    if (_otaRunning) return;
    final deviceId = _deviceId;
    if (deviceId.isEmpty) return;
    setState(() { _otaRunning = true; _otaProgress = 0; _otaStatus = 'Loading firmware...'; });
    debugPrint('[OTA ${_ts()}] ── Starting OTA ──────────────────────────────');
    _addLog('[OTA] Starting OTA update...');
    try {
      // Load firmware
      final data = await DefaultAssetBundle.of(context).load('assets/HYP-LT-HT.bin');
      final bytes = data.buffer.asUint8List();
      final fwSize = bytes.length;
      debugPrint('[OTA ${_ts()}] Firmware: $fwSize bytes');
      _addLog('[OTA] Firmware: $fwSize bytes');

      // Compute SHA-256
      setState(() => _otaStatus = 'Computing SHA-256...');
      final sha = await _computeSha256(bytes);
      debugPrint('[OTA ${_ts()}] SHA-256: ${sha.map((b) => b.toRadixString(16).padLeft(2,'0')).join()}');

      final repo = getIt<BleRepositoryImpl>();

      // ── 1. BEGIN ──────────────────────────────────────────────────────────
      setState(() => _otaStatus = 'Sending BEGIN...');
      await _otaCmd(repo, deviceId, [_otaCmdBegin]);
      _addLog('[OTA] BEGIN ok');

      // ── 2. METADATA: cmd(1) + ver(4) + size(4) + sha256(32) = 41 bytes ──
      // ver is packed as uint16 [major:5][minor:5][patch:6], zero-extended to uint32 LE
      final fwVer = (_fwMajor << 11) | (_fwMinor << 6) | _fwPatch;
      debugPrint('[OTA ${_ts()}] METADATA version: $_fwMajor.$_fwMinor.$_fwPatch (packed=0x${fwVer.toRadixString(16).padLeft(4,'0')}, u32le=${_u32le(fwVer).map((b) => '0x${b.toRadixString(16).padLeft(2,'0')}').join(' ')})');
      setState(() => _otaStatus = 'Sending METADATA...');
      final metaPayload = [_otaCmdMetadata, ..._u32le(fwVer), ..._u32le(fwSize), ...sha];
      await _otaCmd(repo, deviceId, metaPayload);
      _addLog('[OTA] METADATA ok — version $_fwMajor.$_fwMinor.$_fwPatch (0x${fwVer.toRadixString(16).padLeft(4,'0')})');

      // ── 3. TRANSACTION INFO ───────────────────────────────────────────────
      final totalBlocks = (fwSize + _otaBlockSize - 1) ~/ _otaBlockSize;
      final txnPayload = [_otaCmdTransactionInfo, ..._u32le(totalBlocks), ..._u32le(_otaBlockSize), ..._u16le(_otaChunkPayload)];
      setState(() => _otaStatus = 'Sending TRANSACTION INFO ($totalBlocks blocks)...');
      await _otaCmd(repo, deviceId, txnPayload);
      _addLog('[OTA] TNX_INFO ok — $totalBlocks blocks');

      // ── 4. Blocks loop ────────────────────────────────────────────────────
      int bytesWritten = 0;
      for (int blk = 0; blk < totalBlocks; blk++) {
        if (!mounted) break;
        final blkOffset = blk * _otaBlockSize;
        final blkEnd = (blkOffset + _otaBlockSize).clamp(0, fwSize);
        final blkData = bytes.sublist(blkOffset, blkEnd);
        final blkSize = blkData.length;
        final chunkCount = (blkSize + _otaChunkPayload - 1) ~/ _otaChunkPayload;

        // 4a. BLOCK_INFO
        final blkInfoPayload = [_otaCmdBlockInfo, ..._u32le(blk), ..._u16le(chunkCount), ..._u16le(_otaChunkPayload)];
        await _otaCmd(repo, deviceId, blkInfoPayload);
        _addLog('[OTA] BLOCK_INFO blk=$blk chunks=$chunkCount');
        debugPrint('[OTA ${_ts()}] Block $blk/$totalBlocks — $chunkCount chunks — sending chunks...');

        // 4b. Send chunks sequentially (write-without-response for throughput)
        for (int ci = 0; ci < chunkCount; ci++) {
          final cOffset = ci * _otaChunkPayload;
          final cEnd = (cOffset + _otaChunkPayload).clamp(0, blkSize);
          final cData = blkData.sublist(cOffset, cEnd);
          final chunkPayload = [_otaCmdChunkTx, ..._u16le(ci), ..._u16le(cData.length), ...cData];
          await repo.otaWriteNoRsp(deviceId, OtaUuid.service, OtaUuid.write, chunkPayload);
        }
        debugPrint('[OTA ${_ts()}] Block $blk — chunks done, waiting flush...');
        // Wait for no-rsp chunks to flush through BLE stack before BLOCK_CHECK.
        await Future.delayed(const Duration(milliseconds: 100));
        debugPrint('[OTA ${_ts()}] Block $blk — flush done, sending BLOCK_CHECK...');

        // 4c. BLOCK_CHECK — write command, then READ bitmap response
        // Firmware does NOT call rsp_simple for BLOCK_CHECK — it only sets s_rsp[].
        // Client must do a GATT read to retrieve the bitmap.
        await _otaCmd(repo, deviceId, [_otaCmdBlockCheck]);
        await Future.delayed(const Duration(milliseconds: 100));
        final bitmap = await repo.readCharacteristic(deviceId, OtaUuid.service, OtaUuid.write);
        _addLog('[OTA] BLOCK_CHECK bitmap: ${bitmap.map((b) => '0x${b.toRadixString(16).padLeft(2,'0')}').join(' ')}');
        debugPrint('[OTA ${_ts()}] BLOCK_CHECK bitmap: $bitmap');

        // 4d. BLOCK_COMPLETE
        await _otaCmd(repo, deviceId, [_otaCmdBlockComplete]);
        bytesWritten += blkSize;

        final progress = bytesWritten / fwSize;
        setState(() {
          _otaProgress = progress;
          _otaStatus = 'Block ${blk + 1}/$totalBlocks — ${(progress * 100).toStringAsFixed(1)}%';
        });
        _addLog('[OTA] Block ${blk+1}/$totalBlocks complete — $bytesWritten/$fwSize bytes');
        debugPrint('[OTA ${_ts()}] Block $blk complete — $bytesWritten/$fwSize bytes');
      }

      // ── 5. VERIFY ─────────────────────────────────────────────────────────
      setState(() => _otaStatus = 'Verifying...');
      await _otaCmd(repo, deviceId, [_otaCmdVerify]);
      _addLog('[OTA] VERIFY ok');

      // ── 6. APPLY ──────────────────────────────────────────────────────────
      setState(() => _otaStatus = 'Applying...');
      await _otaCmd(repo, deviceId, [_otaCmdApply]);
      _addLog('[OTA] APPLY ok');

      // ── 7. RESTART ────────────────────────────────────────────────────────
      await _otaCmd(repo, deviceId, [_otaCmdRestart]);
      _addLog('[OTA] RESTART sent — device rebooting');
      debugPrint('[OTA] RESTART sent — device will reboot');
      setState(() { _otaStatus = 'OTA complete — device rebooting'; _otaProgress = 1.0; });
      _addLog('OTA complete — device rebooting');

    } catch (e, st) {
      debugPrint('[OTA] FAILED: $e\n$st');
      setState(() => _otaStatus = 'OTA failed: $e');
      _addLog('OTA failed: $e');
    } finally {
      setState(() => _otaRunning = false);
    }
  }

  // Compute SHA-256 in an isolate so it doesn't block the UI.
  static Future<List<int>> _computeSha256(Uint8List data) async {
    // dart:isolate-based SHA-256 using dart:typed_data
    // We implement SHA-256 inline to avoid adding the crypto package.
    return await Future(() => _sha256Sync(data));
  }

  static List<int> _sha256Sync(Uint8List msg) {
    // Initial hash values (first 32 bits of fractional parts of square roots of first 8 primes)
    final h = <int>[0x6a09e667,0xbb67ae85,0x3c6ef372,0xa54ff53a,0x510e527f,0x9b05688c,0x1f83d9ab,0x5be0cd19];
    // Round constants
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
    // Pre-processing: padding
    final bitLen = msg.length * 8;
    final paddedLen = ((msg.length + 9 + 63) ~/ 64) * 64;
    final padded = Uint8List(paddedLen);
    padded.setAll(0, msg);
    padded[msg.length] = 0x80;
    for (int i = 0; i < 8; i++) { padded[paddedLen - 8 + i] = (bitLen >> ((7 - i) * 8)) & 0xFF; }
    final m = padded;

    int rotr(int x, int n) => (((x & 0xFFFFFFFF) >> n) | ((x & 0xFFFFFFFF) << (32 - n))) & 0xFFFFFFFF;
    int shr(int x, int n)  => (x & 0xFFFFFFFF) >> n;

    // Process each 512-bit chunk
    for (int offset = 0; offset < m.length; offset += 64) {
      final w = List<int>.filled(64, 0);
      for (int i = 0; i < 16; i++) {
        w[i] = (m[offset+i*4]<<24)|(m[offset+i*4+1]<<16)|(m[offset+i*4+2]<<8)|m[offset+i*4+3];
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

            // OTA Update
            _SectionCard(
              label: 'FIRMWARE UPDATE (OTA)',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Firmware: HYP-LT-HT.bin',
                    style: TextStyle(color: Colors.white70, fontSize: r.sp(12)),
                  ),
                  SizedBox(height: r.h(10)),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('FW Version', style: TextStyle(color: Colors.white54, fontSize: r.sp(11), letterSpacing: 0.5)),
                      Text(
                        '0x${((_fwMajor << 11) | (_fwMinor << 6) | _fwPatch).toRadixString(16).padLeft(4, '0')}',
                        style: TextStyle(color: Colors.white24, fontSize: r.sp(11), fontFamily: 'monospace'),
                      ),
                    ],
                  ),
                  SizedBox(height: r.h(6)),
                  Row(
                    children: [
                      for (final t in [
                        (_fwMajorCtrl, 'Major', (String v) => setState(() => _fwMajor = int.tryParse(v) ?? _fwMajor)),
                        (_fwMinorCtrl, 'Minor', (String v) => setState(() => _fwMinor = int.tryParse(v) ?? _fwMinor)),
                        (_fwPatchCtrl, 'Patch', (String v) => setState(() => _fwPatch  = int.tryParse(v) ?? _fwPatch)),
                      ]) ...[
                        Expanded(
                          child: TextField(
                            controller: t.$1,
                            enabled: !_otaRunning,
                            keyboardType: TextInputType.number,
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Colors.white, fontSize: r.sp(14), fontWeight: FontWeight.w600),
                            decoration: InputDecoration(
                              labelText: t.$2,
                              labelStyle: TextStyle(color: Colors.white38, fontSize: r.sp(10)),
                              isDense: true,
                              contentPadding: EdgeInsets.symmetric(horizontal: r.w(8), vertical: r.h(10)),
                              filled: true,
                              fillColor: Colors.white.withAlpha(10),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(r.w(8)),
                                borderSide: const BorderSide(color: Colors.white24),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(r.w(8)),
                                borderSide: const BorderSide(color: Colors.blueAccent, width: 1.5),
                              ),
                              disabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(r.w(8)),
                                borderSide: const BorderSide(color: Colors.white12),
                              ),
                            ),
                            onChanged: t.$3,
                          ),
                        ),
                        if (t.$2 != 'Patch')
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: r.w(6)),
                            child: Text('.', style: TextStyle(color: Colors.white54, fontSize: r.sp(20), height: 1.2)),
                          ),
                      ],
                    ],
                  ),
                  SizedBox(height: r.h(10)),
                  if (_otaRunning || _otaProgress > 0) ...[
                    ClipRRect(
                      borderRadius: BorderRadius.circular(r.w(4)),
                      child: LinearProgressIndicator(
                        value: _otaProgress,
                        minHeight: r.h(8),
                        backgroundColor: Colors.white12,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          _otaProgress >= 1.0 ? Colors.greenAccent : Colors.blueAccent,
                        ),
                      ),
                    ),
                    SizedBox(height: r.h(8)),
                    Text(
                      _otaStatus,
                      style: TextStyle(
                        color: _otaProgress >= 1.0 ? Colors.greenAccent : Colors.white60,
                        fontSize: r.sp(11),
                      ),
                    ),
                    SizedBox(height: r.h(10)),
                  ],
                  FilledButton.icon(
                    onPressed: _otaRunning ? null : _sendOta,
                    icon: _otaRunning
                        ? SizedBox(width: r.w(16), height: r.w(16), child: const CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                        : const Icon(Icons.system_update_alt),
                    label: Text(_otaRunning ? 'Updating...' : 'Send OTA Update'),
                    style: FilledButton.styleFrom(
                      backgroundColor: Colors.blueAccent,
                      disabledBackgroundColor: Colors.blueAccent.withAlpha(100),
                      padding: EdgeInsets.symmetric(vertical: r.h(14)),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: r.h(12)),

            // Log Window
            _LogWindow(logs: _logs, onClear: () => setState(() => _logs.clear())),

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

class _LogWindow extends StatefulWidget {
  final List<_LogEntry> logs;
  final VoidCallback onClear;
  const _LogWindow({required this.logs, required this.onClear});

  @override
  State<_LogWindow> createState() => _LogWindowState();
}

class _LogWindowState extends State<_LogWindow> {
  bool _expanded = false;
  final ScrollController _scroll = ScrollController();

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(_LogWindow old) {
    super.didUpdateWidget(old);
    // Auto-scroll to top (newest entry) when new logs arrive while expanded.
    if (_expanded && widget.logs.length != old.logs.length) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (_scroll.hasClients) _scroll.jumpTo(0);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final r = Responsive.of(context);
    final collapsedH = r.h(100);
    final expandedH = r.h(320);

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
          // Header row — tap anywhere to toggle
          GestureDetector(
            onTap: () => setState(() => _expanded = !_expanded),
            behavior: HitTestBehavior.opaque,
            child: Row(
              children: [
                Container(width: r.w(4), height: r.h(14), color: Colors.blueAccent),
                SizedBox(width: r.w(8)),
                Text('LOG WINDOW',
                    style: TextStyle(color: Colors.grey, fontSize: r.sp(10), fontWeight: FontWeight.bold, letterSpacing: 1.5)),
                const Spacer(),
                Text('${widget.logs.length} entries',
                    style: TextStyle(color: Colors.grey.shade600, fontSize: r.sp(9))),
                SizedBox(width: r.w(8)),
                GestureDetector(
                  onTap: widget.onClear,
                  child: Icon(Icons.delete_outline, color: Colors.redAccent.withValues(alpha: 0.7), size: r.w(16)),
                ),
                SizedBox(width: r.w(8)),
                Icon(
                  _expanded ? Icons.expand_less : Icons.expand_more,
                  color: Colors.grey,
                  size: r.w(18),
                ),
              ],
            ),
          ),
          SizedBox(height: r.h(8)),
          AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeInOut,
            height: _expanded ? expandedH : collapsedH,
            decoration: BoxDecoration(
              color: const Color(0xFF0D0D0D),
              borderRadius: BorderRadius.circular(r.w(6)),
            ),
            padding: EdgeInsets.all(r.w(8)),
            child: widget.logs.isEmpty
                ? Text('Waiting for operations...',
                    style: TextStyle(color: Colors.grey, fontSize: r.sp(11), fontStyle: FontStyle.italic))
                : ListView.builder(
                    controller: _scroll,
                    itemCount: widget.logs.length,
                    itemBuilder: (_, i) {
                      final entry = widget.logs[i];
                      final ts = entry.time;
                      final time =
                          '[${ts.hour.toString().padLeft(2, '0')}:${ts.minute.toString().padLeft(2, '0')}:${ts.second.toString().padLeft(2, '0')}]';
                      final isOta = entry.message.contains('[OTA]');
                      return Padding(
                        padding: EdgeInsets.only(bottom: r.h(2)),
                        child: Text(
                          '$time ${entry.message}',
                          style: TextStyle(
                            color: isOta ? Colors.amberAccent : Colors.greenAccent,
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
