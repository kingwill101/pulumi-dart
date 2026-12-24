// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_contentwarehouse_v1_enum_type_options.dart';
import 'google_cloud_contentwarehouse_v1_property_definition_retrieval_importance.dart';
import 'google_cloud_contentwarehouse_v1_property_definition_schema_source.dart';
import 'google_cloud_contentwarehouse_v1_property_type_options.dart';

/// Defines the metadata for a schema property.
class const GoogleCloudContentwarehouseV1PropertyDefinition({
  /// Date time property. It is not supported by CMEK compliant deployment.
  final pulumi.Input<Map<String, dynamic>?>? dateTimeTypeOptions,

  /// The display-name for the property, used for front-end.
  final pulumi.Input<String?>? displayName,

  /// Enum/categorical property.
  final pulumi.Input<GoogleCloudContentwarehouseV1EnumTypeOptions?>?
  enumTypeOptions,

  /// Float property.
  final pulumi.Input<Map<String, dynamic>?>? floatTypeOptions,

  /// Integer property.
  final pulumi.Input<Map<String, dynamic>?>? integerTypeOptions,

  /// Whether the property can be filtered. If this is a sub-property, all the parent properties must be marked filterable.
  final pulumi.Input<bool?>? isFilterable,

  /// Whether the property is user supplied metadata. This out-of-the box placeholder setting can be used to tag derived properties. Its value and interpretation logic should be implemented by API user.
  final pulumi.Input<bool?>? isMetadata,

  /// Whether the property can have multiple values.
  final pulumi.Input<bool?>? isRepeatable,

  /// Whether the property is mandatory. Default is 'false', i.e. populating property value can be skipped. If 'true' then user must populate the value for this property.
  final pulumi.Input<bool?>? isRequired,

  /// Indicates that the property should be included in a global search.
  final pulumi.Input<bool?>? isSearchable,

  /// Map property.
  final pulumi.Input<Map<String, dynamic>?>? mapTypeOptions,

  /// The name of the metadata property. Must be unique within a document schema and is case insensitive. Names must be non-blank, start with a letter, and can contain alphanumeric characters and: /, :, -, _, and .
  required final pulumi.Input<String> name,

  /// Nested structured data property.
  final pulumi.Input<GoogleCloudContentwarehouseV1PropertyTypeOptions?>?
  propertyTypeOptions,

  /// The retrieval importance of the property during search.
  final pulumi.Input<
    GoogleCloudContentwarehouseV1PropertyDefinitionRetrievalImportance?
  >?
  retrievalImportance,

  /// The mapping information between this property to another schema source.
  final pulumi.Input<
    List<GoogleCloudContentwarehouseV1PropertyDefinitionSchemaSource>?
  >?
  schemaSources,

  /// Text/string property.
  final pulumi.Input<Map<String, dynamic>?>? textTypeOptions,

  /// Timestamp property. It is not supported by CMEK compliant deployment.
  final pulumi.Input<Map<String, dynamic>?>? timestampTypeOptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dateTimeTypeOptions': ?dateTimeTypeOptions,
      'displayName': ?displayName,
      'enumTypeOptions':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudContentwarehouseV1EnumTypeOptions,
            Map<String, dynamic>
          >(enumTypeOptions, (value) => value.toMap()),
      'floatTypeOptions': ?floatTypeOptions,
      'integerTypeOptions': ?integerTypeOptions,
      'isFilterable': ?isFilterable,
      'isMetadata': ?isMetadata,
      'isRepeatable': ?isRepeatable,
      'isRequired': ?isRequired,
      'isSearchable': ?isSearchable,
      'mapTypeOptions': ?mapTypeOptions,
      'name': name,
      'propertyTypeOptions':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudContentwarehouseV1PropertyTypeOptions,
            Map<String, dynamic>
          >(propertyTypeOptions, (value) => value.toMap()),
      'retrievalImportance':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudContentwarehouseV1PropertyDefinitionRetrievalImportance,
            String
          >(retrievalImportance, (value) => value.wireValue),
      'schemaSources':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudContentwarehouseV1PropertyDefinitionSchemaSource>,
            List<Map<String, dynamic>>
          >(
            schemaSources,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudContentwarehouseV1PropertyDefinitionSchemaSource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'textTypeOptions': ?textTypeOptions,
      'timestampTypeOptions': ?timestampTypeOptions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dateTimeTypeOptions: pulumi.decodeOptionalInput(
        map['dateTimeTypeOptions'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      enumTypeOptions: pulumi.decodeOptionalObjectInput(
        map['enumTypeOptions'],
        GoogleCloudContentwarehouseV1EnumTypeOptions.fromMap,
      ),
      floatTypeOptions: pulumi.decodeOptionalInput(
        map['floatTypeOptions'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      integerTypeOptions: pulumi.decodeOptionalInput(
        map['integerTypeOptions'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      isFilterable: pulumi.decodeOptionalInput(
        map['isFilterable'],
        pulumi.decodeBool,
      ),
      isMetadata: pulumi.decodeOptionalInput(
        map['isMetadata'],
        pulumi.decodeBool,
      ),
      isRepeatable: pulumi.decodeOptionalInput(
        map['isRepeatable'],
        pulumi.decodeBool,
      ),
      isRequired: pulumi.decodeOptionalInput(
        map['isRequired'],
        pulumi.decodeBool,
      ),
      isSearchable: pulumi.decodeOptionalInput(
        map['isSearchable'],
        pulumi.decodeBool,
      ),
      mapTypeOptions: pulumi.decodeOptionalInput(
        map['mapTypeOptions'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      propertyTypeOptions: pulumi.decodeOptionalObjectInput(
        map['propertyTypeOptions'],
        GoogleCloudContentwarehouseV1PropertyTypeOptions.fromMap,
      ),
      retrievalImportance: pulumi.decodeEnumOptionalInput(
        map['retrievalImportance'],
        GoogleCloudContentwarehouseV1PropertyDefinitionRetrievalImportance
            .fromValue,
      ),
      schemaSources: pulumi.decodeOptionalInput(
        map['schemaSources'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudContentwarehouseV1PropertyDefinitionSchemaSource.fromMap,
        ),
      ),
      textTypeOptions: pulumi.decodeOptionalInput(
        map['textTypeOptions'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      timestampTypeOptions: pulumi.decodeOptionalInput(
        map['timestampTypeOptions'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
    );
  }
}
