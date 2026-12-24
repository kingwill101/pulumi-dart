// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Database role definition that is assigned to a user.
class const DatabaseRoleResponse({
  /// Database scope that the role is assigned to.
  required final pulumi.Input<String> db,

  /// The role that is assigned to the user on the database scope.
  required final pulumi.Input<String> role,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'db': db, 'role': role};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      db: pulumi.decodeInput(map['db'], pulumi.decodeString),
      role: pulumi.decodeInput(map['role'], pulumi.decodeString),
    );
  }
}
