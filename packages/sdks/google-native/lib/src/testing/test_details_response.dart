// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Additional details about the progress of the running test.
class const TestDetailsResponse({
  /// If the TestState is ERROR, then this string will contain human-readable details about the error.
  required final pulumi.Input<String> errorMessage,

  /// Human-readable, detailed descriptions of the test's progress. For example: "Provisioning a device", "Starting Test". During the course of execution new data may be appended to the end of progress_messages.
  required final pulumi.Input<List<String>> progressMessages,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errorMessage': errorMessage,
      'progressMessages': progressMessages,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errorMessage: pulumi.decodeInput(
        map['errorMessage'],
        pulumi.decodeString,
      ),
      progressMessages: pulumi.decodeInput(
        map['progressMessages'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
