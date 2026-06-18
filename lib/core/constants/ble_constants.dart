class BleConstants {
  static const int scanDurationSeconds = 10;
  static const int connectionTimeoutSeconds = 30;
  static const int rssiUpdateIntervalMs = 1000;
  static const int maxLogEntries = 500;

  static const String unknownDevice = 'Unknown Device';
  static const String unknownId = 'Unknown ID';
}

class RssiThreshold {
  static const int excellent = -60;
  static const int good = -70;
  static const int fair = -80;
}
