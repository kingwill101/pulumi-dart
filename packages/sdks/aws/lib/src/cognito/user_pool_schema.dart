// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'user_pool_schema_number_attribute_constraints.dart';
import 'user_pool_schema_string_attribute_constraints.dart';

class const UserPoolSchema({
  /// Attribute data type. Must be one of `Boolean`, `Number`, `String`, `DateTime`.
  required final pulumi.Input<String> attributeDataType,

  /// Whether the attribute type is developer only.
  final pulumi.Input<bool?>? developerOnlyAttribute,

  /// Whether the attribute can be changed once it has been created.
  final pulumi.Input<bool?>? mutable,

  /// Name of the attribute.
  required final pulumi.Input<String> name,

  /// Configuration block for the constraints for an attribute of the number type. Detailed below.
  final pulumi.Input<UserPoolSchemaNumberAttributeConstraints?>?
  numberAttributeConstraints,

  /// Whether a user pool attribute is required. If the attribute is required and the user does not provide a value, registration or sign-in will fail.
  final pulumi.Input<bool?>? required,

  /// Constraints for an attribute of the string type. Detailed below.
  final pulumi.Input<UserPoolSchemaStringAttributeConstraints?>?
  stringAttributeConstraints,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributeDataType': attributeDataType,
      'developerOnlyAttribute': ?developerOnlyAttribute,
      'mutable': ?mutable,
      'name': name,
      'numberAttributeConstraints':
          ?pulumi.Input.mapOptionalInputValue<
            UserPoolSchemaNumberAttributeConstraints,
            Map<String, dynamic>
          >(numberAttributeConstraints, (value) => value.toMap()),
      'required': ?required,
      'stringAttributeConstraints':
          ?pulumi.Input.mapOptionalInputValue<
            UserPoolSchemaStringAttributeConstraints,
            Map<String, dynamic>
          >(stringAttributeConstraints, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributeDataType: pulumi.decodeInput(
        map['attributeDataType'],
        pulumi.decodeString,
      ),
      developerOnlyAttribute: pulumi.decodeOptionalInput(
        map['developerOnlyAttribute'],
        pulumi.decodeBool,
      ),
      mutable: pulumi.decodeOptionalInput(map['mutable'], pulumi.decodeBool),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      numberAttributeConstraints: pulumi.decodeOptionalObjectInput(
        map['numberAttributeConstraints'],
        UserPoolSchemaNumberAttributeConstraints.fromMap,
      ),
      required: pulumi.decodeOptionalInput(map['required'], pulumi.decodeBool),
      stringAttributeConstraints: pulumi.decodeOptionalObjectInput(
        map['stringAttributeConstraints'],
        UserPoolSchemaStringAttributeConstraints.fromMap,
      ),
    );
  }
}
