// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'schema_version_schema_entity_type_enum_values.dart';
import 'schema_version_schema_entity_type_property.dart';

class const SchemaVersionSchemaEntityType({
  /// The entity type that this type is derived from. For now, one and only one should be set.
  final pulumi.Input<List<String>?>? baseTypes,

  /// User defined name for the type.
  final pulumi.Input<String?>? displayName,

  /// Defines a list of enum values.
  /// Structure is documented below.
  final pulumi.Input<SchemaVersionSchemaEntityTypeEnumValues?>? enumValues,

  /// Name of the type. It must be unique within the schema file and cannot be a "Common Type".
  required final pulumi.Input<String> name,

  /// Defines properties that can be part of the entity type.
  /// Structure is documented below.
  final pulumi.Input<List<SchemaVersionSchemaEntityTypeProperty>?>? properties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'baseTypes': ?baseTypes,
      'displayName': ?displayName,
      'enumValues':
          ?pulumi.Input.mapOptionalInputValue<
            SchemaVersionSchemaEntityTypeEnumValues,
            Map<String, dynamic>
          >(enumValues, (value) => value.toMap()),
      'name': name,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            List<SchemaVersionSchemaEntityTypeProperty>,
            List<Map<String, dynamic>>
          >(
            properties,
            (value) =>
                pulumi.Input.encodeList<
                  SchemaVersionSchemaEntityTypeProperty,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      baseTypes: pulumi.decodeOptionalInput(
        map['baseTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      enumValues: pulumi.decodeOptionalObjectInput(
        map['enumValues'],
        SchemaVersionSchemaEntityTypeEnumValues.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => pulumi.decodeObjectList(
          value,
          SchemaVersionSchemaEntityTypeProperty.fromMap,
        ),
      ),
    );
  }
}
