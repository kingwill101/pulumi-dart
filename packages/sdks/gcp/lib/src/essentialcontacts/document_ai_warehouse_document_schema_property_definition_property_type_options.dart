// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'document_ai_warehouse_document_schema_property_definition_property_type_options_property_definition.dart';

class const DocumentAiWarehouseDocumentSchemaPropertyDefinitionPropertyTypeOptions({
  /// Defines the metadata for a schema property.
  /// Structure is documented below.
  required final pulumi.Input<
    List<
      DocumentAiWarehouseDocumentSchemaPropertyDefinitionPropertyTypeOptionsPropertyDefinition
    >
  >
  propertyDefinitions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'propertyDefinitions':
          pulumi.Input.mapInputValue<
            List<
              DocumentAiWarehouseDocumentSchemaPropertyDefinitionPropertyTypeOptionsPropertyDefinition
            >,
            List<Map<String, dynamic>>
          >(
            propertyDefinitions,
            (value) =>
                pulumi.Input.encodeList<
                  DocumentAiWarehouseDocumentSchemaPropertyDefinitionPropertyTypeOptionsPropertyDefinition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      propertyDefinitions: pulumi.decodeInput(
        map['propertyDefinitions'],
        (value) => pulumi.decodeObjectList(
          value,
          DocumentAiWarehouseDocumentSchemaPropertyDefinitionPropertyTypeOptionsPropertyDefinition
              .fromMap,
        ),
      ),
    );
  }
}
