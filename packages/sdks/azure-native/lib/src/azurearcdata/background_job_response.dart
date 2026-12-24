// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The background job details.
class const BackgroundJobResponse({
  /// The end time of the background job.
  final pulumi.Input<String?>? endTime,

  /// The execution state of the background job.
  final pulumi.Input<String?>? executionState,

  /// The last execution status of the background job.
  final pulumi.Input<String?>? lastExecutionStatus,

  /// The last execution time of the background job.
  final pulumi.Input<String?>? lastExecutionTime,

  /// The start time of the background job.
  final pulumi.Input<String?>? startTime,

  /// The state of the background job.
  final pulumi.Input<String?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endTime': ?endTime,
      'executionState': ?executionState,
      'lastExecutionStatus': ?lastExecutionStatus,
      'lastExecutionTime': ?lastExecutionTime,
      'startTime': ?startTime,
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endTime: pulumi.decodeOptionalInput(map['endTime'], pulumi.decodeString),
      executionState: pulumi.decodeOptionalInput(
        map['executionState'],
        pulumi.decodeString,
      ),
      lastExecutionStatus: pulumi.decodeOptionalInput(
        map['lastExecutionStatus'],
        pulumi.decodeString,
      ),
      lastExecutionTime: pulumi.decodeOptionalInput(
        map['lastExecutionTime'],
        pulumi.decodeString,
      ),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
    );
  }
}
