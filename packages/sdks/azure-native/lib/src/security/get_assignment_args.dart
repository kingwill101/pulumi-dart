// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_security_get_assignment_args_doc}
/// Arguments for getAssignment.
/// {@endtemplate}
/// {@macro pulumi_security_get_assignment_args_doc}
class const GetAssignmentArgs({
  /// The security assignment key - unique key for the standard assignment
  required final pulumi.Input<String> assignmentId,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assignmentId': assignmentId,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assignmentId: pulumi.decodeInput(
        map['assignmentId'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
