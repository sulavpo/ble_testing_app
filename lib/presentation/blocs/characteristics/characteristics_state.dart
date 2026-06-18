part of 'characteristics_bloc.dart';

enum CharacteristicOperationStatus { idle, loading, success, failure }

class CharacteristicOperationResult {
  final String charUuid;
  final CharacteristicOperationStatus status;
  final List<int>? value;
  final String? error;
  final String operationType;

  const CharacteristicOperationResult({
    required this.charUuid,
    required this.status,
    this.value,
    this.error,
    required this.operationType,
  });
}

class CharacteristicsState extends Equatable {
  final Map<String, List<int>> characteristicValues;
  final Map<String, List<CharacteristicNotification>> notifications;
  final Set<String> subscribedCharacteristics;
  final Map<String, CharacteristicOperationResult> operationResults;

  const CharacteristicsState({
    this.characteristicValues = const {},
    this.notifications = const {},
    this.subscribedCharacteristics = const {},
    this.operationResults = const {},
  });

  CharacteristicsState copyWith({
    Map<String, List<int>>? characteristicValues,
    Map<String, List<CharacteristicNotification>>? notifications,
    Set<String>? subscribedCharacteristics,
    Map<String, CharacteristicOperationResult>? operationResults,
  }) {
    return CharacteristicsState(
      characteristicValues: characteristicValues ?? this.characteristicValues,
      notifications: notifications ?? this.notifications,
      subscribedCharacteristics: subscribedCharacteristics ?? this.subscribedCharacteristics,
      operationResults: operationResults ?? this.operationResults,
    );
  }

  bool isSubscribed(String charUuid) => subscribedCharacteristics.contains(charUuid);
  List<int>? getValue(String charUuid) => characteristicValues[charUuid];
  List<CharacteristicNotification> getNotifications(String charUuid) =>
      notifications[charUuid] ?? [];

  @override
  List<Object?> get props =>
      [characteristicValues, notifications, subscribedCharacteristics, operationResults];
}
