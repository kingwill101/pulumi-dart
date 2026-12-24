// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'attempt_status_response.dart';

/// Status of the task.
class const TaskStatusResponse({
  /// The number of attempts dispatched. This count includes attempts which have been dispatched but haven't received a response.
  required final pulumi.Input<int> attemptDispatchCount,

  /// The number of attempts which have received a response. This field is not calculated for pull tasks.
  required final pulumi.Input<int> attemptResponseCount,

  /// The status of the task's first attempt. Only dispatch_time will be set. The other AttemptStatus information is not retained by Cloud Tasks. This field is not calculated for pull tasks.
  required final pulumi.Input<AttemptStatusResponse> firstAttemptStatus,

  /// The status of the task's last attempt. This field is not calculated for pull tasks.
  required final pulumi.Input<AttemptStatusResponse> lastAttemptStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attemptDispatchCount': attemptDispatchCount,
      'attemptResponseCount': attemptResponseCount,
      'firstAttemptStatus':
          pulumi.Input.mapInputValue<
            AttemptStatusResponse,
            Map<String, dynamic>
          >(firstAttemptStatus, (value) => value.toMap()),
      'lastAttemptStatus':
          pulumi.Input.mapInputValue<
            AttemptStatusResponse,
            Map<String, dynamic>
          >(lastAttemptStatus, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attemptDispatchCount: pulumi.decodeInput(
        map['attemptDispatchCount'],
        pulumi.decodeInt,
      ),
      attemptResponseCount: pulumi.decodeInput(
        map['attemptResponseCount'],
        pulumi.decodeInt,
      ),
      firstAttemptStatus: pulumi.decodeObjectInput(
        map['firstAttemptStatus'],
        AttemptStatusResponse.fromMap,
      ),
      lastAttemptStatus: pulumi.decodeObjectInput(
        map['lastAttemptStatus'],
        AttemptStatusResponse.fromMap,
      ),
    );
  }
}
