// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_blueprint_get_assignment_args_doc}
/// Arguments for getAssignment.
/// {@endtemplate}
/// {@macro pulumi_blueprint_get_assignment_args_doc}
class const GetAssignmentArgs({
  /// Name of the blueprint assignment.
  required final pulumi.Input<String> assignmentName,

  /// The scope of the resource. Valid scopes are: management group (format: '/providers/Microsoft.Management/managementGroups/{managementGroup}'), subscription (format: '/subscriptions/{subscriptionId}').
  required final pulumi.Input<String> resourceScope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assignmentName': assignmentName,
      'resourceScope': resourceScope,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assignmentName: pulumi.decodeInput(
        map['assignmentName'],
        pulumi.decodeString,
      ),
      resourceScope: pulumi.decodeInput(
        map['resourceScope'],
        pulumi.decodeString,
      ),
    );
  }
}
