// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_azureresiliencemanagement_get_goal_assignment_args_doc}
/// Arguments for getGoalAssignment.
/// {@endtemplate}
/// {@macro pulumi_azureresiliencemanagement_get_goal_assignment_args_doc}
class const GetGoalAssignmentArgs({
  /// The name of the GoalAssignment
  required final pulumi.Input<String> goalAssignmentName,

  /// The name of the service group.
  required final pulumi.Input<String> serviceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'goalAssignmentName': goalAssignmentName,
      'serviceGroupName': serviceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      goalAssignmentName: pulumi.decodeInput(
        map['goalAssignmentName'],
        pulumi.decodeString,
      ),
      serviceGroupName: pulumi.decodeInput(
        map['serviceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
