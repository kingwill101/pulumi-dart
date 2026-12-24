// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAccessRulesResultScope({
  /// The contact email address of the user.
  required final pulumi.Input<String> email,

  /// Defines an identifier.
  required final pulumi.Input<String> id,

  /// Defines the scope of the rule.
  /// Available values: "user", "organization".
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'email': email, 'id': id, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      email: pulumi.decodeInput(map['email'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
