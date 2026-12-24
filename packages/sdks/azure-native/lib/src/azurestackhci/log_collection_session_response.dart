// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'log_collection_error_response.dart';

/// Log Collection Session details of the cluster.
class const LogCollectionSessionResponse({
  /// CorrelationId of the log collection
  required final pulumi.Input<String> correlationId,

  /// End Time of the logs when it was collected
  required final pulumi.Input<String> endTimeCollected,

  /// Log Collection Error details of the cluster.
  required final pulumi.Input<LogCollectionErrorResponse> logCollectionError,

  /// LogCollection job type
  required final pulumi.Input<String> logCollectionJobType,

  /// LogCollection status
  required final pulumi.Input<String> logCollectionStatus,

  /// End Time of the logs when it was collected
  required final pulumi.Input<String> logEndTime,

  /// Size of the logs collected
  required final pulumi.Input<double> logSize,

  /// Start Time of the logs when it was collected
  required final pulumi.Input<String> logStartTime,

  /// Duration of logs collected
  required final pulumi.Input<String> timeCollected,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'correlationId': correlationId,
      'endTimeCollected': endTimeCollected,
      'logCollectionError':
          pulumi.Input.mapInputValue<
            LogCollectionErrorResponse,
            Map<String, dynamic>
          >(logCollectionError, (value) => value.toMap()),
      'logCollectionJobType': logCollectionJobType,
      'logCollectionStatus': logCollectionStatus,
      'logEndTime': logEndTime,
      'logSize': logSize,
      'logStartTime': logStartTime,
      'timeCollected': timeCollected,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      correlationId: pulumi.decodeInput(
        map['correlationId'],
        pulumi.decodeString,
      ),
      endTimeCollected: pulumi.decodeInput(
        map['endTimeCollected'],
        pulumi.decodeString,
      ),
      logCollectionError: pulumi.decodeObjectInput(
        map['logCollectionError'],
        LogCollectionErrorResponse.fromMap,
      ),
      logCollectionJobType: pulumi.decodeInput(
        map['logCollectionJobType'],
        pulumi.decodeString,
      ),
      logCollectionStatus: pulumi.decodeInput(
        map['logCollectionStatus'],
        pulumi.decodeString,
      ),
      logEndTime: pulumi.decodeInput(map['logEndTime'], pulumi.decodeString),
      logSize: pulumi.decodeInput(map['logSize'], pulumi.decodeNumber),
      logStartTime: pulumi.decodeInput(
        map['logStartTime'],
        pulumi.decodeString,
      ),
      timeCollected: pulumi.decodeInput(
        map['timeCollected'],
        pulumi.decodeString,
      ),
    );
  }
}
