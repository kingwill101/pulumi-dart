// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A (sub) field of a type.
class const FieldHealthcareV1beta1({
  /// The maximum number of times this field can be repeated. 0 or -1 means unbounded.
  final pulumi.Input<int?>? maxOccurs,

  /// The minimum number of times this field must be present/repeated.
  final pulumi.Input<int?>? minOccurs,

  /// The name of the field. For example, "PID-1" or just "1".
  final pulumi.Input<String?>? name,

  /// The HL7v2 table this field refers to. For example, PID-15 (Patient's Primary Language) usually refers to table "0296".
  final pulumi.Input<String?>? table,

  /// The type of this field. A Type with this name must be defined in an Hl7TypesConfig.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxOccurs': ?maxOccurs,
      'minOccurs': ?minOccurs,
      'name': ?name,
      'table': ?table,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxOccurs: pulumi.decodeOptionalInput(map['maxOccurs'], pulumi.decodeInt),
      minOccurs: pulumi.decodeOptionalInput(map['minOccurs'], pulumi.decodeInt),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      table: pulumi.decodeOptionalInput(map['table'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
