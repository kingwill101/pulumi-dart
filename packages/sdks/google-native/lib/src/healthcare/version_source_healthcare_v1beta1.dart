// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes a selector for extracting and matching an MSH field to a value.
class const VersionSourceHealthcareV1beta1({
  /// The field to extract from the MSH segment. For example, "3.1" or "18[1].1".
  final pulumi.Input<String?>? mshField,

  /// The value to match with the field. For example, "My Application Name" or "2.3".
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'mshField': ?mshField, 'value': ?value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mshField: pulumi.decodeOptionalInput(
        map['mshField'],
        pulumi.decodeString,
      ),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
