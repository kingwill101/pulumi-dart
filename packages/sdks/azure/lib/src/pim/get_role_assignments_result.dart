// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_role_assignments_role_assignment.dart';

/// Result data returned by getRoleAssignments.
class const GetRoleAssignmentsResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final bool? limitAtScope,

  /// The principal ID.
  final String? principalId,

  /// A `roleAssignments` block as defined below.
  final List<GetRoleAssignmentsRoleAssignment>? roleAssignments,
  final String? scope,
  final String? tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'limitAtScope': ?limitAtScope,
      'principalId': ?principalId,
      'roleAssignments': ?switch (roleAssignments) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRoleAssignmentsRoleAssignment,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'scope': ?scope,
      'tenantId': ?tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      limitAtScope: pulumi.decodeOptional(
        map['limitAtScope'],
        pulumi.decodeBool,
      ),
      principalId: pulumi.decodeOptional(
        map['principalId'],
        pulumi.decodeString,
      ),
      roleAssignments: pulumi.decodeOptional(
        map['roleAssignments'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRoleAssignmentsRoleAssignment.fromMap,
        ),
      ),
      scope: pulumi.decodeOptional(map['scope'], pulumi.decodeString),
      tenantId: pulumi.decodeOptional(map['tenantId'], pulumi.decodeString),
    );
  }
}
