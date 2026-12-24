// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The set of roles permitted through this Role Definition.
class const RoleResponse({
  /// The database name the role is applied.
  final pulumi.Input<String?>? db,

  /// The role name.
  final pulumi.Input<String?>? role,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'db': ?db, 'role': ?role};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      db: pulumi.decodeOptionalInput(map['db'], pulumi.decodeString),
      role: pulumi.decodeOptionalInput(map['role'], pulumi.decodeString),
    );
  }
}
