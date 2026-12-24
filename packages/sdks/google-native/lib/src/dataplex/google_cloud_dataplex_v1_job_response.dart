// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dataplex_v1_task_execution_spec_response.dart';

/// A job represents an instance of a task.
class const GoogleCloudDataplexV1JobResponse({
  /// The time when the job ended.
  required final pulumi.Input<String> endTime,

  /// Spec related to how a task is executed.
  required final pulumi.Input<GoogleCloudDataplexV1TaskExecutionSpecResponse>
  executionSpec,

  /// User-defined labels for the task.
  required final pulumi.Input<Map<String, String>> labels,

  /// Additional information about the current state.
  required final pulumi.Input<String> message,

  /// The relative resource name of the job, of the form: projects/{project_number}/locations/{location_id}/lakes/{lake_id}/tasks/{task_id}/jobs/{job_id}.
  required final pulumi.Input<String> name,

  /// The number of times the job has been retried (excluding the initial attempt).
  required final pulumi.Input<int> retryCount,

  /// The underlying service running a job.
  required final pulumi.Input<String> service,

  /// The full resource name for the job run under a particular service.
  required final pulumi.Input<String> serviceJob,

  /// The time when the job was started.
  required final pulumi.Input<String> startTime,

  /// Execution state for the job.
  required final pulumi.Input<String> state,

  /// Job execution trigger.
  required final pulumi.Input<String> trigger,

  /// System generated globally unique ID for the job.
  required final pulumi.Input<String> uid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endTime': endTime,
      'executionSpec':
          pulumi.Input.mapInputValue<
            GoogleCloudDataplexV1TaskExecutionSpecResponse,
            Map<String, dynamic>
          >(executionSpec, (value) => value.toMap()),
      'labels': labels,
      'message': message,
      'name': name,
      'retryCount': retryCount,
      'service': service,
      'serviceJob': serviceJob,
      'startTime': startTime,
      'state': state,
      'trigger': trigger,
      'uid': uid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endTime: pulumi.decodeInput(map['endTime'], pulumi.decodeString),
      executionSpec: pulumi.decodeObjectInput(
        map['executionSpec'],
        GoogleCloudDataplexV1TaskExecutionSpecResponse.fromMap,
      ),
      labels: pulumi.decodeInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      retryCount: pulumi.decodeInput(map['retryCount'], pulumi.decodeInt),
      service: pulumi.decodeInput(map['service'], pulumi.decodeString),
      serviceJob: pulumi.decodeInput(map['serviceJob'], pulumi.decodeString),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      trigger: pulumi.decodeInput(map['trigger'], pulumi.decodeString),
      uid: pulumi.decodeInput(map['uid'], pulumi.decodeString),
    );
  }
}
