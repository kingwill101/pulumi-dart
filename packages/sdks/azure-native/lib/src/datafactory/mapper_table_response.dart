// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mapper_dsl_connector_properties_response.dart';
import 'mapper_table_schema_response.dart';

/// CDC table details.
class const MapperTableResponse({
  /// List of name/value pairs for connection properties.
  final pulumi.Input<List<MapperDslConnectorPropertiesResponse>?>?
  dslConnectorProperties,

  /// Name of the table.
  final pulumi.Input<String?>? name,

  /// List of columns for the source table.
  final pulumi.Input<List<MapperTableSchemaResponse>?>? schema,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dslConnectorProperties':
          ?pulumi.Input.mapOptionalInputValue<
            List<MapperDslConnectorPropertiesResponse>,
            List<Map<String, dynamic>>
          >(
            dslConnectorProperties,
            (value) =>
                pulumi.Input.encodeList<
                  MapperDslConnectorPropertiesResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'schema':
          ?pulumi.Input.mapOptionalInputValue<
            List<MapperTableSchemaResponse>,
            List<Map<String, dynamic>>
          >(
            schema,
            (value) =>
                pulumi.Input.encodeList<
                  MapperTableSchemaResponse,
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
          MapperDslConnectorPropertiesResponse.fromMap,
        ),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      schema: pulumi.decodeOptionalInput(
        map['schema'],
        (value) =>
            pulumi.decodeObjectList(value, MapperTableSchemaResponse.fromMap),
      ),
    );
  }
}
