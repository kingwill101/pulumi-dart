// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'status_response.dart';

/// The status of a task attempt.
class const AttemptResponse({
  /// The time that this attempt was dispatched. `dispatch_time` will be truncated to the nearest microsecond.
  required final pulumi.Input<String> dispatchTime,

  /// The response from the worker for this attempt. If `response_time` is unset, then the task has not been attempted or is currently running and the `response_status` field is meaningless.
  required final pulumi.Input<StatusResponse> responseStatus,

  /// The time that this attempt response was received. `response_time` will be truncated to the nearest microsecond.
  required final pulumi.Input<String> responseTime,

  /// The time that this attempt was scheduled. `schedule_time` will be truncated to the nearest microsecond.
  required final pulumi.Input<String> scheduleTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dispatchTime': dispatchTime,
      'responseStatus':
          pulumi.Input.mapInputValue<StatusResponse, Map<String, dynamic>>(
            responseStatus,
            (value) => value.toMap(),
          ),
      'responseTime': responseTime,
      'scheduleTime': scheduleTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dispatchTime: pulumi.decodeInput(
        map['dispatchTime'],
        pulumi.decodeString,
      ),
      responseStatus: pulumi.decodeObjectInput(
        map['responseStatus'],
        StatusResponse.fromMap,
      ),
      responseTime: pulumi.decodeInput(
        map['responseTime'],
        pulumi.decodeString,
      ),
      scheduleTime: pulumi.decodeInput(
        map['scheduleTime'],
        pulumi.decodeString,
      ),
    );
  }
}
