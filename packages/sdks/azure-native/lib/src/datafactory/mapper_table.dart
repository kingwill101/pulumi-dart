// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mapper_dsl_connector_properties.dart';
import 'mapper_table_schema.dart';

/// CDC table details.
class const MapperTable({
  /// List of name/value pairs for connection properties.
  final pulumi.Input<List<MapperDslConnectorProperties>?>?
  dslConnectorProperties,

  /// Name of the table.
  final pulumi.Input<String?>? name,

  /// List of columns for the source table.
  final pulumi.Input<List<MapperTableSchema>?>? schema,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dslConnectorProperties':
          ?pulumi.Input.mapOptionalInputValue<
            List<MapperDslConnectorProperties>,
            List<Map<String, dynamic>>
          >(
            dslConnectorProperties,
            (value) =>
                pulumi.Input.encodeList<
                  MapperDslConnectorProperties,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'schema':
          ?pulumi.Input.mapOptionalInputValue<
            List<MapperTableSchema>,
            List<Map<String, dynamic>>
          >(
            schema,
            (value) =>
                pulumi.Input.encodeList<
                  MapperTableSchema,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dslConnectorProperties: pulumi.decodeOptionalInput(
        map['dslConnectorProperties'],
        (value) => pulumi.decodeObjectList(
          value,
          MapperDslConnectorProperties.fromMap,
        ),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      schema: pulumi.decodeOptionalInput(
        map['schema'],
        (value) => pulumi.decodeObjectList(value, MapperTableSchema.fromMap),
      ),
    );
  }
}
