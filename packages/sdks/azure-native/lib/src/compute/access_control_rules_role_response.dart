// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties of an Access Control Rule Role.
class const AccessControlRulesRoleResponse({
  /// The name of the role.
  required final pulumi.Input<String> name,

  /// A list of privileges needed by this role.
  required final pulumi.Input<List<String>> privileges,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'privileges': privileges};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      privileges: pulumi.decodeInput(
        map['privileges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
