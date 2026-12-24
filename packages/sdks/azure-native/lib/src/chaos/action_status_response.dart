// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'experiment_execution_action_target_details_properties_response.dart';

/// Model that represents the an action and its status.
class const ActionStatusResponse({
  /// The id of the action status.
  required final pulumi.Input<String> actionId,

  /// The name of the action status.
  required final pulumi.Input<String> actionName,

  /// String that represents the end time of the action.
  required final pulumi.Input<String> endTime,

  /// String that represents the start time of the action.
  required final pulumi.Input<String> startTime,

  /// The status of the action.
  required final pulumi.Input<String> status,

  /// The array of targets.
  required final pulumi.Input<
    List<ExperimentExecutionActionTargetDetailsPropertiesResponse>
  >
  targets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionId': actionId,
      'actionName': actionName,
      'endTime': endTime,
      'startTime': startTime,
      'status': status,
      'targets':
          pulumi.Input.mapInputValue<
            List<ExperimentExecutionActionTargetDetailsPropertiesResponse>,
            List<Map<String, dynamic>>
          >(
            targets,
            (value) =>
                pulumi.Input.encodeList<
                  ExperimentExecutionActionTargetDetailsPropertiesResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionId: pulumi.decodeInput(map['actionId'], pulumi.decodeString),
      actionName: pulumi.decodeInput(map['actionName'], pulumi.decodeString),
      endTime: pulumi.decodeInput(map['endTime'], pulumi.decodeString),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      targets: pulumi.decodeInput(
        map['targets'],
        (value) => pulumi.decodeObjectList(
          value,
          ExperimentExecutionActionTargetDetailsPropertiesResponse.fromMap,
        ),
      ),
    );
  }
}
