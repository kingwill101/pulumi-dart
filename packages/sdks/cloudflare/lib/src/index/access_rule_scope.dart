// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AccessRuleScope({
  /// The contact email address of the user.
  final pulumi.Input<String?>? email,

  /// Defines an identifier.
  final pulumi.Input<String?>? id,

  /// Defines the scope of the rule.
  /// Available values: "user", "organization".
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'email': ?email, 'id': ?id, 'type': ?type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      email: pulumi.decodeOptionalInput(map['email'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
