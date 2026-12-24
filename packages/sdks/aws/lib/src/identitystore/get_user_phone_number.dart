// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetUserPhoneNumber({
  /// When `true`, this is the primary phone number associated with the user.
  required final pulumi.Input<bool> primary,

  /// The type of phone number.
  required final pulumi.Input<String> type,

  /// The user's phone number.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'primary': primary, 'type': type, 'value': value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      primary: pulumi.decodeInput(map['primary'], pulumi.decodeBool),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
