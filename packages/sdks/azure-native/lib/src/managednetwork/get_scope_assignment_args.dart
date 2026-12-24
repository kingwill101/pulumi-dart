// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_managednetwork_get_scope_assignment_args_doc}
/// Arguments for getScopeAssignment.
/// {@endtemplate}
/// {@macro pulumi_managednetwork_get_scope_assignment_args_doc}
class const GetScopeAssignmentArgs({
  /// The base resource of the scope assignment.
  required final pulumi.Input<String> scope,

  /// The name of the scope assignment to get.
  required final pulumi.Input<String> scopeAssignmentName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'scope': scope,
      'scopeAssignmentName': scopeAssignmentName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
      scopeAssignmentName: pulumi.decodeInput(
        map['scopeAssignmentName'],
        pulumi.decodeString,
      ),
    );
  }
}
