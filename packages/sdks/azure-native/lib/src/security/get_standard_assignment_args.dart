// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_security_get_standard_assignment_args_doc}
/// Arguments for getStandardAssignment.
/// {@endtemplate}
/// {@macro pulumi_security_get_standard_assignment_args_doc}
class const GetStandardAssignmentArgs({
  /// The fully qualified Azure Resource manager identifier of the resource.
  required final pulumi.Input<String> resourceId,

  /// The standard assignments assignment key - unique key for the standard assignment
  required final pulumi.Input<String> standardAssignmentName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceId': resourceId,
      'standardAssignmentName': standardAssignmentName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceId: pulumi.decodeInput(map['resourceId'], pulumi.decodeString),
      standardAssignmentName: pulumi.decodeInput(
        map['standardAssignmentName'],
        pulumi.decodeString,
      ),
    );
  }
}
