// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A (sub) field of a type.
class const FieldResponseHealthcareV1beta1({
  /// The maximum number of times this field can be repeated. 0 or -1 means unbounded.
  required final pulumi.Input<int> maxOccurs,

  /// The minimum number of times this field must be present/repeated.
  required final pulumi.Input<int> minOccurs,

  /// The name of the field. For example, "PID-1" or just "1".
  required final pulumi.Input<String> name,

  /// The HL7v2 table this field refers to. For example, PID-15 (Patient's Primary Language) usually refers to table "0296".
  required final pulumi.Input<String> table,

  /// The type of this field. A Type with this name must be defined in an Hl7TypesConfig.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxOccurs': maxOccurs,
      'minOccurs': minOccurs,
      'name': name,
      'table': table,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxOccurs: pulumi.decodeInput(map['maxOccurs'], pulumi.decodeInt),
      minOccurs: pulumi.decodeInput(map['minOccurs'], pulumi.decodeInt),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      table: pulumi.decodeInput(map['table'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
