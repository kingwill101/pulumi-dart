// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApplicationRolesApisConfigRole({
  /// IAM role name, such as `roles/editor`.
  required final pulumi.Input<String> role,

  /// (Output)
  /// Whether Application Design Center added the role.
  final pulumi.Input<bool?>? systemProvided,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'role': role, 'systemProvided': ?systemProvided};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      role: pulumi.decodeInput(map['role'], pulumi.decodeString),
      systemProvided: pulumi.decodeOptionalInput(
        map['systemProvided'],
        pulumi.decodeBool,
      ),
    );
  }
}
