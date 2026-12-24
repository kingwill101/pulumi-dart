// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'any_response.dart';
import 'stack_trace_response.dart';

/// An issue detected occurring during a test execution.
class const TestIssueResponse({
  /// Category of issue. Required.
  required final pulumi.Input<String> category,

  /// A brief human-readable message describing the issue. Required.
  required final pulumi.Input<String> errorMessage,

  /// Severity of issue. Required.
  required final pulumi.Input<String> severity,

  /// Deprecated in favor of stack trace fields inside specific warnings.
  required final pulumi.Input<StackTraceResponse> stackTrace,

  /// Type of issue. Required.
  required final pulumi.Input<String> type,

  /// Warning message with additional details of the issue. Should always be a message from com.google.devtools.toolresults.v1.warnings
  required final pulumi.Input<AnyResponse> warning,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'category': category,
      'errorMessage': errorMessage,
      'severity': severity,
      'stackTrace':
          pulumi.Input.mapInputValue<StackTraceResponse, Map<String, dynamic>>(
            stackTrace,
            (value) => value.toMap(),
          ),
      'type': type,
      'warning': pulumi.Input.mapInputValue<AnyResponse, Map<String, dynamic>>(
        warning,
        (value) => value.toMap(),
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      category: pulumi.decodeInput(map['category'], pulumi.decodeString),
      errorMessage: pulumi.decodeInput(
        map['errorMessage'],
        pulumi.decodeString,
      ),
      severity: pulumi.decodeInput(map['severity'], pulumi.decodeString),
      stackTrace: pulumi.decodeObjectInput(
        map['stackTrace'],
        StackTraceResponse.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      warning: pulumi.decodeObjectInput(map['warning'], AnyResponse.fromMap),
    );
  }
}
