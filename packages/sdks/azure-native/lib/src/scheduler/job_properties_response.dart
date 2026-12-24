// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_action_response.dart';
import 'job_recurrence_response.dart';
import 'job_status_response.dart';

class const JobPropertiesResponse({
  /// Gets or sets the job action.
  final pulumi.Input<JobActionResponse?>? action,

  /// Gets or sets the job recurrence.
  final pulumi.Input<JobRecurrenceResponse?>? recurrence,

  /// Gets or sets the job start time.
  final pulumi.Input<String?>? startTime,

  /// Gets or set the job state.
  final pulumi.Input<String?>? state,

  /// Gets the job status.
  required final pulumi.Input<JobStatusResponse> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action':
          ?pulumi.Input.mapOptionalInputValue<
            JobActionResponse,
            Map<String, dynamic>
          >(action, (value) => value.toMap()),
      'recurrence':
          ?pulumi.Input.mapOptionalInputValue<
            JobRecurrenceResponse,
            Map<String, dynamic>
          >(recurrence, (value) => value.toMap()),
      'startTime': ?startTime,
      'state': ?state,
      'status':
          pulumi.Input.mapInputValue<JobStatusResponse, Map<String, dynamic>>(
            status,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalObjectInput(
        map['action'],
        JobActionResponse.fromMap,
      ),
      recurrence: pulumi.decodeOptionalObjectInput(
        map['recurrence'],
        JobRecurrenceResponse.fromMap,
      ),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      status: pulumi.decodeObjectInput(
        map['status'],
        JobStatusResponse.fromMap,
      ),
    );
  }
}
