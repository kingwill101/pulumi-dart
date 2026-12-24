// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const UserPoolSchemaNumberAttributeConstraints({
  /// Maximum value of an attribute that is of the number data type.
  final pulumi.Input<String?>? maxValue,

  /// Minimum value of an attribute that is of the number data type.
  final pulumi.Input<String?>? minValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'maxValue': ?maxValue, 'minValue': ?minValue};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxValue: pulumi.decodeOptionalInput(
        map['maxValue'],
        pulumi.decodeString,
      ),
      minValue: pulumi.decodeOptionalInput(
        map['minValue'],
        pulumi.decodeString,
      ),
    );
  }
}
