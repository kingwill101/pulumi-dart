// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TagField({
  /// Holds the value for a tag field with boolean type.
  final pulumi.Input<bool?>? boolValue,

  /// (Output)
  /// The display name of this field
  final pulumi.Input<String?>? displayName,

  /// Holds the value for a tag field with double type.
  final pulumi.Input<double?>? doubleValue,

  /// Holds the value for a tag field with enum type. This value must be one of the allowed values in the definition of this enum.
  final pulumi.Input<String?>? enumValue,

  /// The identifier for this object. Format specified above.
  required final pulumi.Input<String> fieldName,

  /// (Output)
  /// The order of this field with respect to other fields in this tag. For example, a higher value can indicate
  /// a more important field. The value can be negative. Multiple fields can have the same order, and field orders
  /// within a tag do not have to be sequential.
  final pulumi.Input<int?>? order,

  /// Holds the value for a tag field with string type.
  final pulumi.Input<String?>? stringValue,

  /// Holds the value for a tag field with timestamp type.
  final pulumi.Input<String?>? timestampValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'boolValue': ?boolValue,
      'displayName': ?displayName,
      'doubleValue': ?doubleValue,
      'enumValue': ?enumValue,
      'fieldName': fieldName,
      'order': ?order,
      'stringValue': ?stringValue,
      'timestampValue': ?timestampValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      boolValue: pulumi.decodeOptionalInput(
        map['boolValue'],
        pulumi.decodeBool,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      doubleValue: pulumi.decodeOptionalInput(
        map['doubleValue'],
        pulumi.decodeNumber,
      ),
      enumValue: pulumi.decodeOptionalInput(
        map['enumValue'],
        pulumi.decodeString,
      ),
      fieldName: pulumi.decodeInput(map['fieldName'], pulumi.decodeString),
      order: pulumi.decodeOptionalInput(map['order'], pulumi.decodeInt),
      stringValue: pulumi.decodeOptionalInput(
        map['stringValue'],
        pulumi.decodeString,
      ),
      timestampValue: pulumi.decodeOptionalInput(
        map['timestampValue'],
        pulumi.decodeString,
      ),
    );
  }
}
