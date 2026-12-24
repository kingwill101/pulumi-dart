// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Mapping of user object ID to role assignments.
class const UserRoleAssignment({
  /// A map of roles to assign to the parent user.
  final pulumi.Input<List<String>?>? roles,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'roles': ?roles};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      roles: pulumi.decodeOptionalInput(
        map['roles'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
