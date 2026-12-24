// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'error_response_workflowexecutions_v1beta.dart';
import 'status_response_workflowexecutions_v1beta.dart';

/// Result data returned by getExecution.
class const GetExecutionWorkflowexecutionsV1betaResult({
  /// Input parameters of the execution represented as a JSON string. The size limit is 32KB. *Note*: If you are using the REST API directly to run your workflow, you must escape any JSON string value of `argument`. Example: `'{"argument":"{\"firstName\":\"FIRST\",\"lastName\":\"LAST\"}"}'`
  final String? argument,

  /// The call logging level associated to this execution.
  final String? callLogLevel,

  /// Marks the end of execution, successful or not.
  final String? endTime,

  /// The error which caused the execution to finish prematurely. The value is only present if the execution's state is `FAILED` or `CANCELLED`.
  final ErrorResponseWorkflowexecutionsV1beta? error,

  /// The resource name of the execution. Format: projects/{project}/locations/{location}/workflows/{workflow}/executions/{execution}
  final String? name,

  /// Output of the execution represented as a JSON string. The value can only be present if the execution's state is `SUCCEEDED`.
  final String? result,

  /// Marks the beginning of execution.
  final String? startTime,

  /// Current state of the execution.
  final String? state,

  /// Status tracks the current steps and progress data of this execution.
  final StatusResponseWorkflowexecutionsV1beta? status,

  /// Revision of the workflow this execution is using.
  final String? workflowRevisionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'argument': ?argument,
      'callLogLevel': ?callLogLevel,
      'endTime': ?endTime,
      'error': ?error?.toMap(),
      'name': ?name,
      'result': ?result,
      'startTime': ?startTime,
      'state': ?state,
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
      endTime: pulumi.decodeOptional(map['endTime'], pulumi.decodeString),
      error: pulumi.decodeNullableObject(
        map['error'],
        ErrorResponseWorkflowexecutionsV1beta.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      result: pulumi.decodeOptional(map['result'], pulumi.decodeString),
      startTime: pulumi.decodeOptional(map['startTime'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      status: pulumi.decodeNullableObject(
        map['status'],
        StatusResponseWorkflowexecutionsV1beta.fromMap,
      ),
      workflowRevisionId: pulumi.decodeOptional(
        map['workflowRevisionId'],
        pulumi.decodeString,
      ),
    );
  }
}
