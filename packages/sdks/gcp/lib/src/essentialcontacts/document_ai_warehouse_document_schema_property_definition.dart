// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'document_ai_warehouse_document_schema_property_definition_enum_type_options.dart';
import 'document_ai_warehouse_document_schema_property_definition_property_type_options.dart';
import 'document_ai_warehouse_document_schema_property_definition_schema_source.dart';

class const DocumentAiWarehouseDocumentSchemaPropertyDefinition({
  /// Date time property. Not supported by CMEK compliant deployment.
  final pulumi.Input<Map<String, dynamic>?>? dateTimeTypeOptions,

  /// The display-name for the property, used for front-end.
  final pulumi.Input<String?>? displayName,

  /// Enum/categorical property.
  /// Structure is documented below.
  final pulumi.Input<
    DocumentAiWarehouseDocumentSchemaPropertyDefinitionEnumTypeOptions?
  >?
  enumTypeOptions,

  /// Float property.
  final pulumi.Input<Map<String, dynamic>?>? floatTypeOptions,

  /// Integer property.
  final pulumi.Input<Map<String, dynamic>?>? integerTypeOptions,

  /// Whether the property can be filtered. If this is a sub-property, all the parent properties must be marked filterable.
  final pulumi.Input<bool?>? isFilterable,

  /// Whether the property is user supplied metadata.
  final pulumi.Input<bool?>? isMetadata,

  /// Whether the property can have multiple values.
  final pulumi.Input<bool?>? isRepeatable,

  /// Whether the property is mandatory.
  final pulumi.Input<bool?>? isRequired,

  /// Indicates that the property should be included in a global search.
  final pulumi.Input<bool?>? isSearchable,

  /// Map property.
  final pulumi.Input<Map<String, dynamic>?>? mapTypeOptions,

  /// The name of the metadata property.
  required final pulumi.Input<String> name,

  /// Nested structured data property.
  /// Structure is documented below.
  final pulumi.Input<
    DocumentAiWarehouseDocumentSchemaPropertyDefinitionPropertyTypeOptions?
  >?
  propertyTypeOptions,

  /// Stores the retrieval importance.
  /// Possible values are: `HIGHEST`, `HIGHER`, `HIGH`, `MEDIUM`, `LOW`, `LOWEST`.
  final pulumi.Input<String?>? retrievalImportance,

  /// The schema source information.
  /// Structure is documented below.
  final pulumi.Input<
    List<DocumentAiWarehouseDocumentSchemaPropertyDefinitionSchemaSource>?
  >?
  schemaSources,

  /// Text property.
  final pulumi.Input<Map<String, dynamic>?>? textTypeOptions,

  /// Timestamp property. Not supported by CMEK compliant deployment.
  final pulumi.Input<Map<String, dynamic>?>? timestampTypeOptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dateTimeTypeOptions': ?dateTimeTypeOptions,
      'displayName': ?displayName,
      'enumTypeOptions':
          ?pulumi.Input.mapOptionalInputValue<
            DocumentAiWarehouseDocumentSchemaPropertyDefinitionEnumTypeOptions,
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
            DocumentAiWarehouseDocumentSchemaPropertyDefinitionPropertyTypeOptions,
            Map<String, dynamic>
          >(propertyTypeOptions, (value) => value.toMap()),
      'retrievalImportance': ?retrievalImportance,
      'schemaSources':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              DocumentAiWarehouseDocumentSchemaPropertyDefinitionSchemaSource
            >,
            List<Map<String, dynamic>>
          >(
            schemaSources,
            (value) =>
                pulumi.Input.encodeList<
                  DocumentAiWarehouseDocumentSchemaPropertyDefinitionSchemaSource,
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
        DocumentAiWarehouseDocumentSchemaPropertyDefinitionEnumTypeOptions
            .fromMap,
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
        DocumentAiWarehouseDocumentSchemaPropertyDefinitionPropertyTypeOptions
            .fromMap,
      ),
      retrievalImportance: pulumi.decodeOptionalInput(
        map['retrievalImportance'],
        pulumi.decodeString,
      ),
      schemaSources: pulumi.decodeOptionalInput(
        map['schemaSources'],
        (value) => pulumi.decodeObjectList(
          value,
          DocumentAiWarehouseDocumentSchemaPropertyDefinitionSchemaSource
              .fromMap,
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
