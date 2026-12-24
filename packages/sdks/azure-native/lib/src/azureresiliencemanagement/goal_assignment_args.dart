// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'goal_assignment_properties.dart';

/// {@template pulumi_azureresiliencemanagement_goal_assignment_args_doc}
/// The set of arguments for GoalAssignment.
/// {@endtemplate}
/// {@macro pulumi_azureresiliencemanagement_goal_assignment_args_doc}
class const GoalAssignmentArgs({
  /// The name of the GoalAssignment
  final pulumi.Input<String?>? goalAssignmentName,

  /// The resource-specific properties for this resource.
  final pulumi.Input<GoalAssignmentProperties?>? properties,

  /// The name of the service group.
  required final pulumi.Input<String> serviceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'goalAssignmentName': ?goalAssignmentName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            GoalAssignmentProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'serviceGroupName': serviceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      goalAssignmentName: pulumi.decodeOptionalInput(
        map['goalAssignmentName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        GoalAssignmentProperties.fromMap,
      ),
      serviceGroupName: pulumi.decodeInput(
        map['serviceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
