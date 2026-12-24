// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents a session for collecting logs from an edge device.
class const LogCollectionJobSessionResponse({
  /// A unique identifier for correlating this log collection session with other operations or sessions.
  required final pulumi.Input<String> correlationId,

  /// The timestamp when log collection ended, in ISO 8601 format.
  required final pulumi.Input<String> endTime,

  /// The size of the collected logs in bytes.
  required final pulumi.Input<int> logSize,

  /// The timestamp when log collection started, in ISO 8601 format.
  required final pulumi.Input<String> startTime,

  /// The status of the log collection session.
  required final pulumi.Input<String> status,

  /// The total time logs were collected for, in ISO 8601 duration format.
  required final pulumi.Input<String> timeCollected,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'correlationId': correlationId,
      'endTime': endTime,
      'logSize': logSize,
      'startTime': startTime,
      'status': status,
      'timeCollected': timeCollected,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      correlationId: pulumi.decodeInput(
        map['correlationId'],
        pulumi.decodeString,
      ),
      endTime: pulumi.decodeInput(map['endTime'], pulumi.decodeString),
      logSize: pulumi.decodeInput(map['logSize'], pulumi.decodeInt),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      timeCollected: pulumi.decodeInput(
        map['timeCollected'],
        pulumi.decodeString,
      ),
    );
  }
}
