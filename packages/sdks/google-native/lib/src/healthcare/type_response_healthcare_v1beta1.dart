// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'field_response_healthcare_v1beta1.dart';

/// A type definition for some HL7v2 type (incl. Segments and Datatypes).
class const TypeResponseHealthcareV1beta1({
  /// The (sub) fields this type has (if not primitive).
  required final pulumi.Input<List<FieldResponseHealthcareV1beta1>> fields,

  /// The name of this type. This would be the segment or datatype name. For example, "PID" or "XPN".
  required final pulumi.Input<String> name,

  /// If this is a primitive type then this field is the type of the primitive For example, STRING. Leave unspecified for composite types.
  required final pulumi.Input<String> primitive,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fields':
          pulumi.Input.mapInputValue<
            List<FieldResponseHealthcareV1beta1>,
            List<Map<String, dynamic>>
          >(
            fields,
            (value) =>
                pulumi.Input.encodeList<
                  FieldResponseHealthcareV1beta1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'primitive': primitive,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fields: pulumi.decodeInput(
        map['fields'],
        (value) => pulumi.decodeObjectList(
          value,
          FieldResponseHealthcareV1beta1.fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      primitive: pulumi.decodeInput(map['primitive'], pulumi.decodeString),
    );
  }
}
