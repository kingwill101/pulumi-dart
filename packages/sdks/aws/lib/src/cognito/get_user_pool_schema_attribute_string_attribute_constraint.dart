// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetUserPoolSchemaAttributeStringAttributeConstraint({
  /// - Maximum allowed length.
  required final pulumi.Input<String> maxLength,

  /// - Minimum allowed length.
  required final pulumi.Input<String> minLength,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'maxLength': maxLength, 'minLength': minLength};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxLength: pulumi.decodeInput(map['maxLength'], pulumi.decodeString),
      minLength: pulumi.decodeInput(map['minLength'], pulumi.decodeString),
    );
  }
}
