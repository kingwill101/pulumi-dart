// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_contentwarehouse_v1_enum_type_options_response.dart';
import 'google_cloud_contentwarehouse_v1_property_definition_schema_source_response.dart';
import 'google_cloud_contentwarehouse_v1_property_type_options_response.dart';

/// Defines the metadata for a schema property.
class const GoogleCloudContentwarehouseV1PropertyDefinitionResponse({
  /// Date time property. It is not supported by CMEK compliant deployment.
  required final pulumi.Input<Map<String, dynamic>> dateTimeTypeOptions,

  /// The display-name for the property, used for front-end.
  required final pulumi.Input<String> displayName,

  /// Enum/categorical property.
  required final pulumi.Input<
    GoogleCloudContentwarehouseV1EnumTypeOptionsResponse
  >
  enumTypeOptions,

  /// Float property.
  required final pulumi.Input<Map<String, dynamic>> floatTypeOptions,

  /// Integer property.
  required final pulumi.Input<Map<String, dynamic>> integerTypeOptions,

  /// Whether the property can be filtered. If this is a sub-property, all the parent properties must be marked filterable.
  required final pulumi.Input<bool> isFilterable,

  /// Whether the property is user supplied metadata. This out-of-the box placeholder setting can be used to tag derived properties. Its value and interpretation logic should be implemented by API user.
  required final pulumi.Input<bool> isMetadata,

  /// Whether the property can have multiple values.
  required final pulumi.Input<bool> isRepeatable,

  /// Whether the property is mandatory. Default is 'false', i.e. populating property value can be skipped. If 'true' then user must populate the value for this property.
  required final pulumi.Input<bool> isRequired,

  /// Indicates that the property should be included in a global search.
  required final pulumi.Input<bool> isSearchable,

  /// Map property.
  required final pulumi.Input<Map<String, dynamic>> mapTypeOptions,

  /// The name of the metadata property. Must be unique within a document schema and is case insensitive. Names must be non-blank, start with a letter, and can contain alphanumeric characters and: /, :, -, _, and .
  required final pulumi.Input<String> name,

  /// Nested structured data property.
  required final pulumi.Input<
    GoogleCloudContentwarehouseV1PropertyTypeOptionsResponse
  >
  propertyTypeOptions,

  /// The retrieval importance of the property during search.
  required final pulumi.Input<String> retrievalImportance,

  /// The mapping information between this property to another schema source.
  required final pulumi.Input<
    List<GoogleCloudContentwarehouseV1PropertyDefinitionSchemaSourceResponse>
  >
  schemaSources,

  /// Text/string property.
  required final pulumi.Input<Map<String, dynamic>> textTypeOptions,

  /// Timestamp property. It is not supported by CMEK compliant deployment.
  required final pulumi.Input<Map<String, dynamic>> timestampTypeOptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dateTimeTypeOptions': dateTimeTypeOptions,
      'displayName': displayName,
      'enumTypeOptions':
          pulumi.Input.mapInputValue<
            GoogleCloudContentwarehouseV1EnumTypeOptionsResponse,
            Map<String, dynamic>
          >(enumTypeOptions, (value) => value.toMap()),
      'floatTypeOptions': floatTypeOptions,
      'integerTypeOptions': integerTypeOptions,
      'isFilterable': isFilterable,
      'isMetadata': isMetadata,
      'isRepeatable': isRepeatable,
      'isRequired': isRequired,
      'isSearchable': isSearchable,
      'mapTypeOptions': mapTypeOptions,
      'name': name,
      'propertyTypeOptions':
          pulumi.Input.mapInputValue<
            GoogleCloudContentwarehouseV1PropertyTypeOptionsResponse,
            Map<String, dynamic>
          >(propertyTypeOptions, (value) => value.toMap()),
      'retrievalImportance': retrievalImportance,
      'schemaSources':
          pulumi.Input.mapInputValue<
            List<
              GoogleCloudContentwarehouseV1PropertyDefinitionSchemaSourceResponse
            >,
            List<Map<String, dynamic>>
          >(
            schemaSources,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudContentwarehouseV1PropertyDefinitionSchemaSourceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'textTypeOptions': textTypeOptions,
      'timestampTypeOptions': timestampTypeOptions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dateTimeTypeOptions: pulumi.decodeInput(
        map['dateTimeTypeOptions'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      enumTypeOptions: pulumi.decodeObjectInput(
        map['enumTypeOptions'],
        GoogleCloudContentwarehouseV1EnumTypeOptionsResponse.fromMap,
      ),
      floatTypeOptions: pulumi.decodeInput(
        map['floatTypeOptions'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      integerTypeOptions: pulumi.decodeInput(
        map['integerTypeOptions'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      isFilterable: pulumi.decodeInput(map['isFilterable'], pulumi.decodeBool),
      isMetadata: pulumi.decodeInput(map['isMetadata'], pulumi.decodeBool),
      isRepeatable: pulumi.decodeInput(map['isRepeatable'], pulumi.decodeBool),
      isRequired: pulumi.decodeInput(map['isRequired'], pulumi.decodeBool),
      isSearchable: pulumi.decodeInput(map['isSearchable'], pulumi.decodeBool),
      mapTypeOptions: pulumi.decodeInput(
        map['mapTypeOptions'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      propertyTypeOptions: pulumi.decodeObjectInput(
        map['propertyTypeOptions'],
        GoogleCloudContentwarehouseV1PropertyTypeOptionsResponse.fromMap,
      ),
      retrievalImportance: pulumi.decodeInput(
        map['retrievalImportance'],
        pulumi.decodeString,
      ),
      schemaSources: pulumi.decodeInput(
        map['schemaSources'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudContentwarehouseV1PropertyDefinitionSchemaSourceResponse
              .fromMap,
        ),
      ),
      textTypeOptions: pulumi.decodeInput(
        map['textTypeOptions'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      timestampTypeOptions: pulumi.decodeInput(
        map['timestampTypeOptions'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
    );
  }
}
