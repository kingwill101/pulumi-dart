// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetProjectEnvironmentTypeUserRoleAssignment({
  /// A list of roles to assign to the `userId`.
  required final pulumi.Input<List<String>> roles,

  /// The user object ID that is assigned roles.
  required final pulumi.Input<String> userId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'roles': roles, 'userId': userId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      roles: pulumi.decodeInput(
        map['roles'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      userId: pulumi.decodeInput(map['userId'], pulumi.decodeString),
    );
  }
}
