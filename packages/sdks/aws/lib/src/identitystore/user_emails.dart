// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const UserEmails({
  /// When `true`, this is the primary email associated with the user.
  final pulumi.Input<bool?>? primary,

  /// The type of email.
  final pulumi.Input<String?>? type,

  /// The email address. This value must be unique across the identity store.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'primary': ?primary,
      'type': ?type,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      primary: pulumi.decodeOptionalInput(map['primary'], pulumi.decodeBool),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
