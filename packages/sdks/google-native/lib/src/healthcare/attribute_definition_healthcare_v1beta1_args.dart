// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'attribute_definition_category_healthcare_v1beta1.dart';

/// {@template pulumi_healthcare_v1beta1_attribute_definition_healthcare_v1beta1_args_doc}
/// The set of arguments for AttributeDefinition.
/// {@endtemplate}
/// {@macro pulumi_healthcare_v1beta1_attribute_definition_healthcare_v1beta1_args_doc}
class const AttributeDefinitionHealthcareV1beta1Args({
  /// Possible values for the attribute. The number of allowed values must not exceed 500. An empty list is invalid. The list can only be expanded after creation.
  required final pulumi.Input<List<String>> allowedValues,

  /// Required. The ID of the Attribute definition to create. The string must match the following regex: `_a-zA-Z{0,255}` and must not be a reserved keyword within the Common Expression Language as listed on https://github.com/google/cel-spec/blob/master/doc/langdef.md.
  required final pulumi.Input<String> attributeDefinitionId,

  /// The category of the attribute. The value of this field cannot be changed after creation.
  required final pulumi.Input<AttributeDefinitionCategoryHealthcareV1beta1>
  category,

  /// Optional. Default values of the attribute in Consents. If no default values are specified, it defaults to an empty value.
  final pulumi.Input<List<String>?>? consentDefaultValues,
  required final pulumi.Input<String> consentStoreId,

  /// Optional. Default value of the attribute in User data mappings. If no default value is specified, it defaults to an empty value. This field is only applicable to attributes of the category `RESOURCE`.
  final pulumi.Input<String?>? dataMappingDefaultValue,
  required final pulumi.Input<String> datasetId,

  /// Optional. A description of the attribute.
  final pulumi.Input<String?>? description,
  final pulumi.Input<String?>? location,

  /// Resource name of the Attribute definition, of the form `projects/{project_id}/locations/{location_id}/datasets/{dataset_id}/consentStores/{consent_store_id}/attributeDefinitions/{attribute_definition_id}`. Cannot be changed after creation.
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedValues': allowedValues,
      'attributeDefinitionId': attributeDefinitionId,
      'category':
          pulumi.Input.mapInputValue<
            AttributeDefinitionCategoryHealthcareV1beta1,
            String
          >(category, (value) => value.wireValue),
      'consentDefaultValues': ?consentDefaultValues,
      'consentStoreId': consentStoreId,
      'dataMappingDefaultValue': ?dataMappingDefaultValue,
      'datasetId': datasetId,
      'description': ?description,
      'location': ?location,
      'name': ?name,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedValues: pulumi.decodeInput(
        map['allowedValues'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      attributeDefinitionId: pulumi.decodeInput(
        map['attributeDefinitionId'],
        pulumi.decodeString,
      ),
      category: pulumi.decodeEnumInput(
        map['category'],
        AttributeDefinitionCategoryHealthcareV1beta1.fromValue,
      ),
      consentDefaultValues: pulumi.decodeOptionalInput(
        map['consentDefaultValues'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      consentStoreId: pulumi.decodeInput(
        map['consentStoreId'],
        pulumi.decodeString,
      ),
      dataMappingDefaultValue: pulumi.decodeOptionalInput(
        map['dataMappingDefaultValue'],
        pulumi.decodeString,
      ),
      datasetId: pulumi.decodeInput(map['datasetId'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
