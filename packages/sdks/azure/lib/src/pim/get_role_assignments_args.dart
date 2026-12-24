// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_pim_get_role_assignments_get_role_assignments_args_doc}
/// Arguments for getRoleAssignments.
/// {@endtemplate}
/// {@macro pulumi_pim_get_role_assignments_get_role_assignments_args_doc}
class const GetRoleAssignmentsArgs({
  /// Whether to limit the result exactly at the specified scope and not above or below it. Defaults to `false`.
  final pulumi.Input<bool?>? limitAtScope,

  /// The principal ID to filter the list of Role Assignments against.
  final pulumi.Input<String?>? principalId,

  /// The scope at which to list Role Assignments.
  required final pulumi.Input<String> scope,

  /// The tenant ID for cross-tenant requests.
  final pulumi.Input<String?>? tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'limitAtScope': ?limitAtScope,
      'principalId': ?principalId,
      'scope': scope,
      'tenantId': ?tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      limitAtScope: pulumi.decodeOptionalInput(
        map['limitAtScope'],
        pulumi.decodeBool,
      ),
      principalId: pulumi.decodeOptionalInput(
        map['principalId'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
    );
  }
}
