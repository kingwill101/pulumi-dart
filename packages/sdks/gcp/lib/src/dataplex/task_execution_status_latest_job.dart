// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TaskExecutionStatusLatestJob({
  /// (Output)
  /// The time when the job ended.
  final pulumi.Input<String?>? endTime,

  /// (Output)
  /// Additional information about the current state.
  final pulumi.Input<String?>? message,

  /// (Output)
  /// The relative resource name of the job, of the form: projects/{project_number}/locations/{locationId}/lakes/{lakeId}/tasks/{taskId}/jobs/{jobId}.
  final pulumi.Input<String?>? name,

  /// (Output)
  /// The number of times the job has been retried (excluding the initial attempt).
  final pulumi.Input<int?>? retryCount,

  /// (Output)
  /// The underlying service running a job.
  final pulumi.Input<String?>? service,

  /// (Output)
  /// The full resource name for the job run under a particular service.
  final pulumi.Input<String?>? serviceJob,

  /// (Output)
  /// The time when the job was started.
  final pulumi.Input<String?>? startTime,

  /// (Output)
  /// Execution state for the job.
  final pulumi.Input<String?>? state,

  /// (Output)
  /// System generated globally unique ID for the job.
  final pulumi.Input<String?>? uid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endTime': ?endTime,
      'message': ?message,
      'name': ?name,
      'retryCount': ?retryCount,
      'service': ?service,
      'serviceJob': ?serviceJob,
      'startTime': ?startTime,
      'state': ?state,
      'uid': ?uid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endTime: pulumi.decodeOptionalInput(map['endTime'], pulumi.decodeString),
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      retryCount: pulumi.decodeOptionalInput(
        map['retryCount'],
        pulumi.decodeInt,
      ),
      service: pulumi.decodeOptionalInput(map['service'], pulumi.decodeString),
      serviceJob: pulumi.decodeOptionalInput(
        map['serviceJob'],
        pulumi.decodeString,
      ),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      uid: pulumi.decodeOptionalInput(map['uid'], pulumi.decodeString),
    );
  }
}
