// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stack_trace_response_workflowexecutions_v1beta.dart';

/// Error describes why the execution was abnormally terminated.
class const ErrorResponseWorkflowexecutionsV1beta({
  /// Human-readable stack trace string.
  required final pulumi.Input<String> context,

  /// Error message and data returned represented as a JSON string.
  required final pulumi.Input<String> payload,

  /// Stack trace with detailed information of where error was generated.
  required final pulumi.Input<StackTraceResponseWorkflowexecutionsV1beta>
  stackTrace,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'context': context,
      'payload': payload,
      'stackTrace':
          pulumi.Input.mapInputValue<
            StackTraceResponseWorkflowexecutionsV1beta,
            Map<String, dynamic>
          >(stackTrace, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      context: pulumi.decodeInput(map['context'], pulumi.decodeString),
      payload: pulumi.decodeInput(map['payload'], pulumi.decodeString),
      stackTrace: pulumi.decodeObjectInput(
        map['stackTrace'],
        StackTraceResponseWorkflowexecutionsV1beta.fromMap,
      ),
    );
  }
}
