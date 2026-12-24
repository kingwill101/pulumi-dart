// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'error_detail_response.dart';

/// The status for an operation or group of operations.
class const UpdateStatusResponse({
  /// The time the operation or group was completed.
  required final pulumi.Input<String> completedTime,

  /// The error details when a failure is encountered.
  required final pulumi.Input<ErrorDetailResponse> error,

  /// The time the operation or group was started.
  required final pulumi.Input<String> startTime,

  /// The State of the operation or group.
  required final pulumi.Input<String> state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'completedTime': completedTime,
      'error':
          pulumi.Input.mapInputValue<ErrorDetailResponse, Map<String, dynamic>>(
            error,
            (value) => value.toMap(),
          ),
      'startTime': startTime,
      'state': state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      completedTime: pulumi.decodeInput(
        map['completedTime'],
        pulumi.decodeString,
      ),
      error: pulumi.decodeObjectInput(
        map['error'],
        ErrorDetailResponse.fromMap,
      ),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
    );
  }
}
