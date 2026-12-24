// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_customerinsights_get_role_assignment_args_doc}
/// Arguments for getRoleAssignment.
/// {@endtemplate}
/// {@macro pulumi_customerinsights_get_role_assignment_args_doc}
class const GetRoleAssignmentArgs({
  /// The name of the role assignment.
  required final pulumi.Input<String> assignmentName,

  /// The name of the hub.
  required final pulumi.Input<String> hubName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assignmentName': assignmentName,
      'hubName': hubName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assignmentName: pulumi.decodeInput(
        map['assignmentName'],
        pulumi.decodeString,
      ),
      hubName: pulumi.decodeInput(map['hubName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
