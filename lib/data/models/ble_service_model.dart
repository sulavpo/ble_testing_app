import 'package:equatable/equatable.dart';

class BleCharacteristicModel extends Equatable {
  final String uuid;
  final String serviceUuid;
  final bool canRead;
  final bool canWrite;
  final bool canWriteWithoutResponse;
  final bool canNotify;
  final bool canIndicate;
  final List<int>? lastValue;
  final bool isSubscribed;
  final List<CharacteristicNotification> notifications;

  const BleCharacteristicModel({
    required this.uuid,
    required this.serviceUuid,
    required this.canRead,
    required this.canWrite,
    required this.canWriteWithoutResponse,
    required this.canNotify,
    required this.canIndicate,
    this.lastValue,
    this.isSubscribed = false,
    this.notifications = const [],
  });

  BleCharacteristicModel copyWith({
    List<int>? lastValue,
    bool? isSubscribed,
    List<CharacteristicNotification>? notifications,
  }) {
    return BleCharacteristicModel(
      uuid: uuid,
      serviceUuid: serviceUuid,
      canRead: canRead,
      canWrite: canWrite,
      canWriteWithoutResponse: canWriteWithoutResponse,
      canNotify: canNotify,
      canIndicate: canIndicate,
      lastValue: lastValue ?? this.lastValue,
      isSubscribed: isSubscribed ?? this.isSubscribed,
      notifications: notifications ?? this.notifications,
    );
  }

  List<String> get propertiesList {
    final props = <String>[];
    if (canRead) props.add('Read');
    if (canWrite) props.add('Write');
    if (canWriteWithoutResponse) props.add('Write NR');
    if (canNotify) props.add('Notify');
    if (canIndicate) props.add('Indicate');
    return props;
  }

  @override
  List<Object?> get props => [uuid, serviceUuid, canRead, canWrite, canWriteWithoutResponse, canNotify, canIndicate, lastValue, isSubscribed];
}

class CharacteristicNotification extends Equatable {
  final DateTime timestamp;
  final List<int> value;

  const CharacteristicNotification({required this.timestamp, required this.value});

  @override
  List<Object?> get props => [timestamp, value];
}

class BleServiceModel extends Equatable {
  final String uuid;
  final bool isPrimary;
  final List<BleCharacteristicModel> characteristics;

  const BleServiceModel({
    required this.uuid,
    required this.isPrimary,
    required this.characteristics,
  });

  @override
  List<Object?> get props => [uuid, isPrimary, characteristics];
}
