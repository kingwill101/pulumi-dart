// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'status_response_cloudtasks_v2beta2.dart';

/// The status of a task attempt.
class const AttemptStatusResponse({
  /// The time that this attempt was dispatched. `dispatch_time` will be truncated to the nearest microsecond.
  required final pulumi.Input<String> dispatchTime,

  /// The response from the target for this attempt. If the task has not been attempted or the task is currently running then the response status is unset.
  required final pulumi.Input<StatusResponseCloudtasksV2beta2> responseStatus,

  /// The time that this attempt response was received. `response_time` will be truncated to the nearest microsecond.
  required final pulumi.Input<String> responseTime,

  /// The time that this attempt was scheduled. `schedule_time` will be truncated to the nearest microsecond.
  required final pulumi.Input<String> scheduleTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dispatchTime': dispatchTime,
      'responseStatus':
          pulumi.Input.mapInputValue<
            StatusResponseCloudtasksV2beta2,
            Map<String, dynamic>
          >(responseStatus, (value) => value.toMap()),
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
        StatusResponseCloudtasksV2beta2.fromMap,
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
