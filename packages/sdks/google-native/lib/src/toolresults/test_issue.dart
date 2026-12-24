// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'any.dart';
import 'stack_trace.dart';
import 'test_issue_category.dart';
import 'test_issue_severity.dart';
import 'test_issue_type.dart';

/// An issue detected occurring during a test execution.
class const TestIssue({
  /// Category of issue. Required.
  final pulumi.Input<TestIssueCategory?>? category,

  /// A brief human-readable message describing the issue. Required.
  final pulumi.Input<String?>? errorMessage,

  /// Severity of issue. Required.
  final pulumi.Input<TestIssueSeverity?>? severity,

  /// Deprecated in favor of stack trace fields inside specific warnings.
  final pulumi.Input<StackTrace?>? stackTrace,

  /// Type of issue. Required.
  final pulumi.Input<TestIssueType?>? type,

  /// Warning message with additional details of the issue. Should always be a message from com.google.devtools.toolresults.v1.warnings
  final pulumi.Input<Any?>? warning,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'category':
          ?pulumi.Input.mapOptionalInputValue<TestIssueCategory, String>(
            category,
            (value) => value.wireValue,
          ),
      'errorMessage': ?errorMessage,
      'severity':
          ?pulumi.Input.mapOptionalInputValue<TestIssueSeverity, String>(
            severity,
            (value) => value.wireValue,
          ),
      'stackTrace':
          ?pulumi.Input.mapOptionalInputValue<StackTrace, Map<String, dynamic>>(
            stackTrace,
            (value) => value.toMap(),
          ),
      'type': ?pulumi.Input.mapOptionalInputValue<TestIssueType, String>(
        type,
        (value) => value.wireValue,
      ),
      'warning': ?pulumi.Input.mapOptionalInputValue<Any, Map<String, dynamic>>(
        warning,
        (value) => value.toMap(),
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      category: pulumi.decodeEnumOptionalInput(
        map['category'],
        TestIssueCategory.fromValue,
      ),
      errorMessage: pulumi.decodeOptionalInput(
        map['errorMessage'],
        pulumi.decodeString,
      ),
      severity: pulumi.decodeEnumOptionalInput(
        map['severity'],
        TestIssueSeverity.fromValue,
      ),
      stackTrace: pulumi.decodeOptionalObjectInput(
        map['stackTrace'],
        StackTrace.fromMap,
      ),
      type: pulumi.decodeEnumOptionalInput(
        map['type'],
        TestIssueType.fromValue,
      ),
      warning: pulumi.decodeOptionalObjectInput(map['warning'], Any.fromMap),
    );
  }
}
