// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A role that can be assigned to a user.
class const EnvironmentRoleResponse({
  /// This is a description of the Role Assignment.
  required final pulumi.Input<String> description,

  /// The common name of the Role Assignment. This is a descriptive name such as 'AcrPush'.
  required final pulumi.Input<String> roleName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'description': description, 'roleName': roleName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      roleName: pulumi.decodeInput(map['roleName'], pulumi.decodeString),
    );
  }
}
