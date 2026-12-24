// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'error_response.dart';
import 'state_error_response.dart';
import 'status_response.dart';

/// Result data returned by getExecution.
class const GetExecutionResult({
  /// Input parameters of the execution represented as a JSON string. The size limit is 32KB. *Note*: If you are using the REST API directly to run your workflow, you must escape any JSON string value of `argument`. Example: `'{"argument":"{\"firstName\":\"FIRST\",\"lastName\":\"LAST\"}"}'`
  final String? argument,

  /// The call logging level associated to this execution.
  final String? callLogLevel,

  /// Measures the duration of the execution.
  final String? duration,

  /// Marks the end of execution, successful or not.
  final String? endTime,

  /// The error which caused the execution to finish prematurely. The value is only present if the execution's state is `FAILED` or `CANCELLED`.
  final ErrorResponse? error,

  /// Labels associated with this execution. Labels can contain at most 64 entries. Keys and values can be no longer than 63 characters and can only contain lowercase letters, numeric characters, underscores, and dashes. Label keys must start with a letter. International characters are allowed. By default, labels are inherited from the workflow but are overridden by any labels associated with the execution.
  final Map<String, String>? labels,

  /// The resource name of the execution. Format: projects/{project}/locations/{location}/workflows/{workflow}/executions/{execution}
  final String? name,

  /// Output of the execution represented as a JSON string. The value can only be present if the execution's state is `SUCCEEDED`.
  final String? result,

  /// Marks the beginning of execution.
  final String? startTime,

  /// Current state of the execution.
  final String? state,

  /// Error regarding the state of the Execution resource. For example, this field will have error details if the execution data is unavailable due to revoked KMS key permissions.
  final StateErrorResponse? stateError,

  /// Status tracks the current steps and progress data of this execution.
  final StatusResponse? status,

  /// Revision of the workflow this execution is using.
  final String? workflowRevisionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'argument': ?argument,
      'callLogLevel': ?callLogLevel,
      'duration': ?duration,
      'endTime': ?endTime,
      'error': ?error?.toMap(),
      'labels': ?labels,
      'name': ?name,
      'result': ?result,
      'startTime': ?startTime,
      'state': ?state,
      'stateError': ?stateError?.toMap(),
      'status': ?status?.toMap(),
      'workflowRevisionId': ?workflowRevisionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      argument: pulumi.decodeOptional(map['argument'], pulumi.decodeString),
      callLogLevel: pulumi.decodeOptional(
        map['callLogLevel'],
        pulumi.decodeString,
      ),
      duration: pulumi.decodeOptional(map['duration'], pulumi.decodeString),
      endTime: pulumi.decodeOptional(map['endTime'], pulumi.decodeString),
      error: pulumi.decodeNullableObject(map['error'], ErrorResponse.fromMap),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      result: pulumi.decodeOptional(map['result'], pulumi.decodeString),
      startTime: pulumi.decodeOptional(map['startTime'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      stateError: pulumi.decodeNullableObject(
        map['stateError'],
        StateErrorResponse.fromMap,
      ),
      status: pulumi.decodeNullableObject(
        map['status'],
        StatusResponse.fromMap,
      ),
      workflowRevisionId: pulumi.decodeOptional(
        map['workflowRevisionId'],
        pulumi.decodeString,
      ),
    );
  }
}
