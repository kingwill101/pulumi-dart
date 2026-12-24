// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'experiment_execution_action_target_details_error_response.dart';

/// Model that represents the Experiment action target details properties model.
class const ExperimentExecutionActionTargetDetailsPropertiesResponse({
  /// The error of the action.
  required final pulumi.Input<
    ExperimentExecutionActionTargetDetailsErrorResponse
  >
  error,

  /// The status of the execution.
  required final pulumi.Input<String> status,

  /// The target for the action.
  required final pulumi.Input<String> target,

  /// String that represents the completed date time.
  required final pulumi.Input<String> targetCompletedTime,

  /// String that represents the failed date time.
  required final pulumi.Input<String> targetFailedTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'error':
          pulumi.Input.mapInputValue<
            ExperimentExecutionActionTargetDetailsErrorResponse,
            Map<String, dynamic>
          >(error, (value) => value.toMap()),
      'status': status,
      'target': target,
      'targetCompletedTime': targetCompletedTime,
      'targetFailedTime': targetFailedTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      error: pulumi.decodeObjectInput(
        map['error'],
        ExperimentExecutionActionTargetDetailsErrorResponse.fromMap,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      target: pulumi.decodeInput(map['target'], pulumi.decodeString),
      targetCompletedTime: pulumi.decodeInput(
        map['targetCompletedTime'],
        pulumi.decodeString,
      ),
      targetFailedTime: pulumi.decodeInput(
        map['targetFailedTime'],
        pulumi.decodeString,
      ),
    );
  }
}
