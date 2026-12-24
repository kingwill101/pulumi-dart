// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'profile_enum_valid_values_format.dart';

/// Property definition.
class const PropertyDefinition({
  /// Array value separator for properties with isArray set.
  final pulumi.Input<String?>? arrayValueSeparator,

  /// Describes valid values for an enum property.
  final pulumi.Input<List<ProfileEnumValidValuesFormat>?>? enumValidValues,

  /// Name of the property.
  required final pulumi.Input<String> fieldName,

  /// Type of the property.
  required final pulumi.Input<String> fieldType,

  /// Indicates if the property is actually an array of the fieldType above on the data api.
  final pulumi.Input<bool?>? isArray,

  /// Whether property is available in graph or not.
  final pulumi.Input<bool?>? isAvailableInGraph,

  /// Indicates if the property is an enum.
  final pulumi.Input<bool?>? isEnum,

  /// Indicates if the property is an flag enum.
  final pulumi.Input<bool?>? isFlagEnum,

  /// Whether the property is an Image.
  final pulumi.Input<bool?>? isImage,

  /// Whether the property is a localized string.
  final pulumi.Input<bool?>? isLocalizedString,

  /// Whether the property is a name or a part of name.
  final pulumi.Input<bool?>? isName,

  /// Whether property value is required on instances, IsRequired field only for Interaction. Profile Instance will not check for required field.
  final pulumi.Input<bool?>? isRequired,

  /// Max length of string. Used only if type is string.
  final pulumi.Input<int?>? maxLength,

  /// The ID associated with the property.
  final pulumi.Input<String?>? propertyId,

  /// URL encoded schema.org item prop link for the property.
  final pulumi.Input<String?>? schemaItemPropLink,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arrayValueSeparator': ?arrayValueSeparator,
      'enumValidValues':
          ?pulumi.Input.mapOptionalInputValue<
            List<ProfileEnumValidValuesFormat>,
            List<Map<String, dynamic>>
          >(
            enumValidValues,
            (value) =>
                pulumi.Input.encodeList<
                  ProfileEnumValidValuesFormat,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'fieldName': fieldName,
      'fieldType': fieldType,
      'isArray': ?isArray,
      'isAvailableInGraph': ?isAvailableInGraph,
      'isEnum': ?isEnum,
      'isFlagEnum': ?isFlagEnum,
      'isImage': ?isImage,
      'isLocalizedString': ?isLocalizedString,
      'isName': ?isName,
      'isRequired': ?isRequired,
      'maxLength': ?maxLength,
      'propertyId': ?propertyId,
      'schemaItemPropLink': ?schemaItemPropLink,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arrayValueSeparator: pulumi.decodeOptionalInput(
        map['arrayValueSeparator'],
        pulumi.decodeString,
      ),
      enumValidValues: pulumi.decodeOptionalInput(
        map['enumValidValues'],
        (value) => pulumi.decodeObjectList(
          value,
          ProfileEnumValidValuesFormat.fromMap,
        ),
      ),
      fieldName: pulumi.decodeInput(map['fieldName'], pulumi.decodeString),
      fieldType: pulumi.decodeInput(map['fieldType'], pulumi.decodeString),
      isArray: pulumi.decodeOptionalInput(map['isArray'], pulumi.decodeBool),
      isAvailableInGraph: pulumi.decodeOptionalInput(
        map['isAvailableInGraph'],
        pulumi.decodeBool,
      ),
      isEnum: pulumi.decodeOptionalInput(map['isEnum'], pulumi.decodeBool),
      isFlagEnum: pulumi.decodeOptionalInput(
        map['isFlagEnum'],
        pulumi.decodeBool,
      ),
      isImage: pulumi.decodeOptionalInput(map['isImage'], pulumi.decodeBool),
      isLocalizedString: pulumi.decodeOptionalInput(
        map['isLocalizedString'],
        pulumi.decodeBool,
      ),
      isName: pulumi.decodeOptionalInput(map['isName'], pulumi.decodeBool),
      isRequired: pulumi.decodeOptionalInput(
        map['isRequired'],
        pulumi.decodeBool,
      ),
      maxLength: pulumi.decodeOptionalInput(map['maxLength'], pulumi.decodeInt),
      propertyId: pulumi.decodeOptionalInput(
        map['propertyId'],
        pulumi.decodeString,
      ),
      schemaItemPropLink: pulumi.decodeOptionalInput(
        map['schemaItemPropLink'],
        pulumi.decodeString,
      ),
    );
  }
}
