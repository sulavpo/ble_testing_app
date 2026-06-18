import 'package:flutter/material.dart';

enum SignalStrength { excellent, good, fair, weak }

class BleUtils {
  static SignalStrength rssiToSignalStrength(int rssi) {
    if (rssi >= -60) return SignalStrength.excellent;
    if (rssi >= -70) return SignalStrength.good;
    if (rssi >= -80) return SignalStrength.fair;
    return SignalStrength.weak;
  }

  static String signalStrengthLabel(SignalStrength strength) {
    switch (strength) {
      case SignalStrength.excellent:
        return 'Excellent';
      case SignalStrength.good:
        return 'Good';
      case SignalStrength.fair:
        return 'Fair';
      case SignalStrength.weak:
        return 'Weak';
    }
  }

  static Color signalStrengthColor(SignalStrength strength) {
    switch (strength) {
      case SignalStrength.excellent:
        return Colors.green;
      case SignalStrength.good:
        return Colors.lightGreen;
      case SignalStrength.fair:
        return Colors.orange;
      case SignalStrength.weak:
        return Colors.red;
    }
  }

  static IconData signalStrengthIcon(SignalStrength strength) {
    switch (strength) {
      case SignalStrength.excellent:
        return Icons.signal_cellular_4_bar;
      case SignalStrength.good:
        return Icons.signal_cellular_alt;
      case SignalStrength.fair:
        return Icons.signal_cellular_alt_2_bar;
      case SignalStrength.weak:
        return Icons.signal_cellular_alt_1_bar;
    }
  }

  static String bytesToHex(List<int> bytes) {
    return bytes.map((b) => b.toRadixString(16).padLeft(2, '0').toUpperCase()).join(' ');
  }

  static String bytesToAscii(List<int> bytes) {
    return bytes.map((b) {
      if (b >= 32 && b < 127) return String.fromCharCode(b);
      return '.';
    }).join();
  }

  static String bytesToUtf8(List<int> bytes) {
    try {
      return String.fromCharCodes(bytes);
    } catch (_) {
      return bytesToAscii(bytes);
    }
  }

  static List<int> hexStringToBytes(String hex) {
    final clean = hex.replaceAll(RegExp(r'\s+'), '');
    final result = <int>[];
    for (var i = 0; i < clean.length; i += 2) {
      if (i + 1 < clean.length) {
        result.add(int.parse(clean.substring(i, i + 2), radix: 16));
      }
    }
    return result;
  }

  // Standard Bluetooth base UUID suffix — only shorten UUIDs that use it.
  static const _btBaseSuffix = '-0000-1000-8000-00805f9b34fb';

  static String shortUuid(String uuid) {
    final lower = uuid.toLowerCase();
    if (lower.length == 36 && lower.endsWith(_btBaseSuffix)) {
      final short = uuid.substring(4, 8).toUpperCase();
      return '0x$short';
    }
    return uuid.toUpperCase();
  }
}
