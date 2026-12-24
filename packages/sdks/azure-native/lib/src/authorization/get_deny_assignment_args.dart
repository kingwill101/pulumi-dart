// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_authorization_get_deny_assignment_args_doc}
/// Arguments for getDenyAssignment.
/// {@endtemplate}
/// {@macro pulumi_authorization_get_deny_assignment_args_doc}
class const GetDenyAssignmentArgs({
  /// The ID of the deny assignment to get.
  required final pulumi.Input<String> denyAssignmentId,

  /// The fully qualified Azure Resource manager identifier of the resource.
  required final pulumi.Input<String> scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'denyAssignmentId': denyAssignmentId,
      'scope': scope,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      denyAssignmentId: pulumi.decodeInput(
        map['denyAssignmentId'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
    );
  }
}
