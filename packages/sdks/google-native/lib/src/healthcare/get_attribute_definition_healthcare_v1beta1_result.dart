// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getAttributeDefinition.
class const GetAttributeDefinitionHealthcareV1beta1Result({
  /// Possible values for the attribute. The number of allowed values must not exceed 500. An empty list is invalid. The list can only be expanded after creation.
  final List<String>? allowedValues,

  /// The category of the attribute. The value of this field cannot be changed after creation.
  final String? category,

  /// Optional. Default values of the attribute in Consents. If no default values are specified, it defaults to an empty value.
  final List<String>? consentDefaultValues,

  /// Optional. Default value of the attribute in User data mappings. If no default value is specified, it defaults to an empty value. This field is only applicable to attributes of the category `RESOURCE`.
  final String? dataMappingDefaultValue,

  /// Optional. A description of the attribute.
  final String? description,

  /// Resource name of the Attribute definition, of the form `projects/{project_id}/locations/{location_id}/datasets/{dataset_id}/consentStores/{consent_store_id}/attributeDefinitions/{attribute_definition_id}`. Cannot be changed after creation.
  final String? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedValues': ?allowedValues,
      'category': ?category,
      'consentDefaultValues': ?consentDefaultValues,
      'dataMappingDefaultValue': ?dataMappingDefaultValue,
      'description': ?description,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedValues: pulumi.decodeOptional(
        map['allowedValues'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      category: pulumi.decodeOptional(map['category'], pulumi.decodeString),
      consentDefaultValues: pulumi.decodeOptional(
        map['consentDefaultValues'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      dataMappingDefaultValue: pulumi.decodeOptional(
        map['dataMappingDefaultValue'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
    );
  }
}
