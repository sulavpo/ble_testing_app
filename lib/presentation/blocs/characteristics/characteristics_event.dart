part of 'characteristics_bloc.dart';

abstract class CharacteristicsEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class CharacteristicReadRequested extends CharacteristicsEvent {
  final String deviceId;
  final String serviceUuid;
  final String charUuid;
  CharacteristicReadRequested(this.deviceId, this.serviceUuid, this.charUuid);
  @override
  List<Object?> get props => [deviceId, serviceUuid, charUuid];
}

class CharacteristicWriteRequested extends CharacteristicsEvent {
  final String deviceId;
  final String serviceUuid;
  final String charUuid;
  final List<int> value;
  final bool withResponse;
  CharacteristicWriteRequested(this.deviceId, this.serviceUuid, this.charUuid, this.value,
      {this.withResponse = true});
  @override
  List<Object?> get props => [deviceId, serviceUuid, charUuid, value, withResponse];
}

class CharacteristicSubscribeRequested extends CharacteristicsEvent {
  final String deviceId;
  final String serviceUuid;
  final String charUuid;
  CharacteristicSubscribeRequested(this.deviceId, this.serviceUuid, this.charUuid);
  @override
  List<Object?> get props => [deviceId, serviceUuid, charUuid];
}

class CharacteristicUnsubscribeRequested extends CharacteristicsEvent {
  final String charUuid;
  CharacteristicUnsubscribeRequested(this.charUuid);
  @override
  List<Object?> get props => [charUuid];
}

class CharacteristicNotificationReceived extends CharacteristicsEvent {
  final String charUuid;
  final List<int> value;
  CharacteristicNotificationReceived(this.charUuid, this.value);
  @override
  List<Object?> get props => [charUuid, value];
}

class CharacteristicsReset extends CharacteristicsEvent {}
