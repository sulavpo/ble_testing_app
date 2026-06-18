# NDS BLE App

Flutter app for discovering and controlling Hypnotik BLE lighting devices. Scans for HYP-prefixed devices, connects via GATT, and provides a light control UI with hue, CCT, brightness sliders, color presets, and on/off toggle. Built with Flutter BLoC and flutter_reactive_ble.

## Features

- Scan for nearby BLE devices filtered by `HYP` name prefix
- Connect to devices via GATT with automatic service discovery
- Light control UI with:
  - Hue slider (0–360°, little-endian uint16)
  - Color temperature slider (2700–6500K, little-endian uint16)
  - Brightness slider (0–100%)
  - Color presets
  - On/Off toggle
- BLE operation log window
- Reconnect support without app restart

## Tech Stack

- **Flutter** 3.38.4 / Dart 3.10.3 (managed via FVM)
- **flutter_reactive_ble** — BLE communication
- **flutter_bloc** — state management
- **get_it** — dependency injection
- **package_info_plus** — app version

## Project Structure

```
lib/
├── core/
│   ├── constants/       # BLE constants
│   ├── di/              # Dependency injection
│   ├── theme/           # App theme
│   └── utils/           # Responsive scaling, BLE utilities
├── data/
│   ├── models/          # BleDeviceModel, BleServiceModel, etc.
│   └── repositories/    # BleRepositoryImpl
├── presentation/
│   ├── blocs/           # Scanner, Device, Characteristics, Logs blocs
│   ├── screens/         # Scanner, DeviceConnection, LightControl, etc.
│   └── widgets/         # Reusable UI components
└── services/            # BleService, PermissionService
```

## Getting Started

### Prerequisites

- [FVM](https://fvm.app/) installed
- Android device with Bluetooth LE support
- Android SDK 21+

### Setup

```bash
# Install Flutter version
fvm install 3.38.4
fvm use 3.38.4

# Install dependencies
fvm flutter pub get

# Run on connected device
fvm flutter run
```

### Permissions

The app requires the following Android permissions (declared in `AndroidManifest.xml`):

- `BLUETOOTH_SCAN`
- `BLUETOOTH_CONNECT`
- `ACCESS_FINE_LOCATION`

## BLE Characteristics

| Name       | UUID                                   | Properties        |
|------------|----------------------------------------|-------------------|
| Service    | `f0e3a80e-350e-090d-b34f-cf9ba8660e2e` | —                 |
| On/Off     | `f084f92e-3c46-f188-e642-68ccadd2df6b` | Write no response |
| Brightness | `f184f92e-3c46-f188-e642-68ccadd2df6b` | Write no response |
| RGB / Hue  | `f284f92e-3c46-f188-e642-68ccadd2df6b` | Write no response |
| CCT        | `f384f92e-3c46-f188-e642-68ccadd2df6b` | Write no response |

### Byte Format

- **Hue** — 2-byte little-endian uint16, degrees (0–360)
- **CCT** — 2-byte little-endian uint16, raw level (0–65535 maps to 2700–6500K)
- **Brightness** — 1-byte uint8 (0–100)
- **On/Off** — 1-byte (`0x01` = ON, `0x00` = OFF)

## License

Private — Hypnotik / NDS
