// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const UserPoolSchemaStringAttributeConstraints({
  /// Maximum length of an attribute value of the string type.
  final pulumi.Input<String?>? maxLength,

  /// Minimum length of an attribute value of the string type.
  final pulumi.Input<String?>? minLength,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'maxLength': ?maxLength, 'minLength': ?minLength};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxLength: pulumi.decodeOptionalInput(
        map['maxLength'],
        pulumi.decodeString,
      ),
      minLength: pulumi.decodeOptionalInput(
        map['minLength'],
        pulumi.decodeString,
      ),
    );
  }
}
