// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A ShareSynchronization data transfer object.
class const ShareSynchronizationResponse({
  /// Email of the user who created the synchronization
  final pulumi.Input<String?>? consumerEmail,

  /// Name of the user who created the synchronization
  final pulumi.Input<String?>? consumerName,

  /// Tenant name of the consumer who created the synchronization
  final pulumi.Input<String?>? consumerTenantName,

  /// synchronization duration
  final pulumi.Input<int?>? durationMs,

  /// End time of synchronization
  final pulumi.Input<String?>? endTime,

  /// message of synchronization
  final pulumi.Input<String?>? message,

  /// start time of synchronization
  final pulumi.Input<String?>? startTime,

  /// Raw Status
  final pulumi.Input<String?>? status,

  /// Synchronization id
  final pulumi.Input<String?>? synchronizationId,

  /// Synchronization mode
  required final pulumi.Input<String> synchronizationMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'consumerEmail': ?consumerEmail,
      'consumerName': ?consumerName,
      'consumerTenantName': ?consumerTenantName,
      'durationMs': ?durationMs,
      'endTime': ?endTime,
      'message': ?message,
      'startTime': ?startTime,
      'status': ?status,
      'synchronizationId': ?synchronizationId,
      'synchronizationMode': synchronizationMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      consumerEmail: pulumi.decodeOptionalInput(
        map['consumerEmail'],
        pulumi.decodeString,
      ),
      consumerName: pulumi.decodeOptionalInput(
        map['consumerName'],
        pulumi.decodeString,
      ),
      consumerTenantName: pulumi.decodeOptionalInput(
        map['consumerTenantName'],
        pulumi.decodeString,
      ),
      durationMs: pulumi.decodeOptionalInput(
        map['durationMs'],
        pulumi.decodeInt,
      ),
      endTime: pulumi.decodeOptionalInput(map['endTime'], pulumi.decodeString),
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      synchronizationId: pulumi.decodeOptionalInput(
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
