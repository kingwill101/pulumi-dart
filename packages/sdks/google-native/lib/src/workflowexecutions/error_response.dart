// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stack_trace_response.dart';

/// Error describes why the execution was abnormally terminated.
class const ErrorResponse({
  /// Human-readable stack trace string.
  required final pulumi.Input<String> context,

  /// Error message and data returned represented as a JSON string.
  required final pulumi.Input<String> payload,

  /// Stack trace with detailed information of where error was generated.
  required final pulumi.Input<StackTraceResponse> stackTrace,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'context': context,
      'payload': payload,
      'stackTrace':
          pulumi.Input.mapInputValue<StackTraceResponse, Map<String, dynamic>>(
            stackTrace,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      context: pulumi.decodeInput(map['context'], pulumi.decodeString),
      payload: pulumi.decodeInput(map['payload'], pulumi.decodeString),
      stackTrace: pulumi.decodeObjectInput(
        map['stackTrace'],
        StackTraceResponse.fromMap,
      ),
    );
  }
}
