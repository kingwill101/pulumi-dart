// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_user_pool_schema_attribute_number_attribute_constraint.dart';
import 'get_user_pool_schema_attribute_string_attribute_constraint.dart';

class const GetUserPoolSchemaAttribute({
  /// - Data type of the attribute (e.g., string, number).
  required final pulumi.Input<String> attributeDataType,

  /// - Whether the attribute is for developer use only.
  required final pulumi.Input<bool> developerOnlyAttribute,

  /// - Whether the attribute can be changed after user creation.
  required final pulumi.Input<bool> mutable,

  /// - Name of the attribute.
  required final pulumi.Input<String> name,
  required final pulumi.Input<
    List<GetUserPoolSchemaAttributeNumberAttributeConstraint>
  >
  numberAttributeConstraints,

  /// - Whether the attribute is required during user registration.
  /// * number_attribute_constraints - Constraints for numeric attributes.
  /// * string_attribute_constraints - Constraints for string attributes.
  required final pulumi.Input<bool> required,
  required final pulumi.Input<
    List<GetUserPoolSchemaAttributeStringAttributeConstraint>
  >
  stringAttributeConstraints,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributeDataType': attributeDataType,
      'developerOnlyAttribute': developerOnlyAttribute,
      'mutable': mutable,
      'name': name,
      'numberAttributeConstraints':
          pulumi.Input.mapInputValue<
            List<GetUserPoolSchemaAttributeNumberAttributeConstraint>,
            List<Map<String, dynamic>>
          >(
            numberAttributeConstraints,
            (value) =>
                pulumi.Input.encodeList<
                  GetUserPoolSchemaAttributeNumberAttributeConstraint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'required': required,
      'stringAttributeConstraints':
          pulumi.Input.mapInputValue<
            List<GetUserPoolSchemaAttributeStringAttributeConstraint>,
            List<Map<String, dynamic>>
          >(
            stringAttributeConstraints,
            (value) =>
                pulumi.Input.encodeList<
                  GetUserPoolSchemaAttributeStringAttributeConstraint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributeDataType: pulumi.decodeInput(
        map['attributeDataType'],
        pulumi.decodeString,
      ),
      developerOnlyAttribute: pulumi.decodeInput(
        map['developerOnlyAttribute'],
        pulumi.decodeBool,
      ),
      mutable: pulumi.decodeInput(map['mutable'], pulumi.decodeBool),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      numberAttributeConstraints: pulumi.decodeInput(
        map['numberAttributeConstraints'],
        (value) => pulumi.decodeObjectList(
          value,
          GetUserPoolSchemaAttributeNumberAttributeConstraint.fromMap,
        ),
      ),
      required: pulumi.decodeInput(map['required'], pulumi.decodeBool),
      stringAttributeConstraints: pulumi.decodeInput(
        map['stringAttributeConstraints'],
        (value) => pulumi.decodeObjectList(
          value,
          GetUserPoolSchemaAttributeStringAttributeConstraint.fromMap,
        ),
      ),
    );
  }
}
