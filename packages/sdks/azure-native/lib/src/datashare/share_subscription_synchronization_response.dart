// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A ShareSubscriptionSynchronization data transfer object.
class const ShareSubscriptionSynchronizationResponse({
  /// Synchronization duration
  required final pulumi.Input<int> durationMs,

  /// End time of synchronization
  required final pulumi.Input<String> endTime,

  /// message of Synchronization
  required final pulumi.Input<String> message,

  /// start time of synchronization
  required final pulumi.Input<String> startTime,

  /// Raw Status
  required final pulumi.Input<String> status,

  /// Synchronization id
  required final pulumi.Input<String> synchronizationId,

  /// Synchronization Mode
  required final pulumi.Input<String> synchronizationMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'durationMs': durationMs,
      'endTime': endTime,
      'message': message,
      'startTime': startTime,
      'status': status,
      'synchronizationId': synchronizationId,
      'synchronizationMode': synchronizationMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      durationMs: pulumi.decodeInput(map['durationMs'], pulumi.decodeInt),
      endTime: pulumi.decodeInput(map['endTime'], pulumi.decodeString),
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      synchronizationId: pulumi.decodeInput(
        map['synchronizationId'],
        pulumi.decodeString,
      ),
      synchronizationMode: pulumi.decodeInput(
        map['synchronizationMode'],
        pulumi.decodeString,
      ),
    );
  }
}
