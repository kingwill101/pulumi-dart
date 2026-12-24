// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'status_response.dart';

/// A record of an attempt to create a workflow invocation for this workflow config.
class const ScheduledExecutionRecordResponse({
  /// The error status encountered upon this attempt to create the workflow invocation, if the attempt was unsuccessful.
  required final pulumi.Input<StatusResponse> errorStatus,

  /// The timestamp of this execution attempt.
  required final pulumi.Input<String> executionTime,

  /// The name of the created workflow invocation, if one was successfully created. Must be in the format `projects/*/locations/*/repositories/*/workflowInvocations/*`.
  required final pulumi.Input<String> workflowInvocation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errorStatus':
          pulumi.Input.mapInputValue<StatusResponse, Map<String, dynamic>>(
            errorStatus,
            (value) => value.toMap(),
          ),
      'executionTime': executionTime,
      'workflowInvocation': workflowInvocation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errorStatus: pulumi.decodeObjectInput(
        map['errorStatus'],
        StatusResponse.fromMap,
      ),
      executionTime: pulumi.decodeInput(
        map['executionTime'],
        pulumi.decodeString,
      ),
      workflowInvocation: pulumi.decodeInput(
        map['workflowInvocation'],
        pulumi.decodeString,
      ),
    );
  }
}
