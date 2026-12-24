// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties of an Access Control Rule RoleAssignment.
class const AccessControlRulesRoleAssignmentResponse({
  /// A list of identities that can access the privileges defined by the role.
  required final pulumi.Input<List<String>> identities,

  /// The name of the role.
  required final pulumi.Input<String> role,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'identities': identities, 'role': role};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identities: pulumi.decodeInput(
        map['identities'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      role: pulumi.decodeInput(map['role'], pulumi.decodeString),
    );
  }
}
