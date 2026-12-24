// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_mapper_mapping.dart';
import 'mapper_connection.dart';
import 'mapper_table.dart';

/// A object which contains list of tables and connection details for a target connection.
class const MapperTargetConnectionsInfo({
  /// Source connection details.
  final pulumi.Input<MapperConnection?>? connection,

  /// List of table mappings.
  final pulumi.Input<List<DataMapperMapping>?>? dataMapperMappings,

  /// List of relationship info among the tables.
  final pulumi.Input<List<dynamic>?>? relationships,

  /// List of source tables for a target connection.
  final pulumi.Input<List<MapperTable>?>? targetEntities,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connection':
          ?pulumi.Input.mapOptionalInputValue<
            MapperConnection,
            Map<String, dynamic>
          >(connection, (value) => value.toMap()),
      'dataMapperMappings':
          ?pulumi.Input.mapOptionalInputValue<
            List<DataMapperMapping>,
            List<Map<String, dynamic>>
          >(
            dataMapperMappings,
            (value) =>
                pulumi.Input.encodeList<
                  DataMapperMapping,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'relationships': ?relationships,
      'targetEntities':
          ?pulumi.Input.mapOptionalInputValue<
            List<MapperTable>,
            List<Map<String, dynamic>>
          >(
            targetEntities,
            (value) =>
                pulumi.Input.encodeList<MapperTable, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connection: pulumi.decodeOptionalObjectInput(
        map['connection'],
        MapperConnection.fromMap,
      ),
      dataMapperMappings: pulumi.decodeOptionalInput(
        map['dataMapperMappings'],
        (value) => pulumi.decodeObjectList(value, DataMapperMapping.fromMap),
      ),
      relationships: pulumi.decodeOptionalInput(
        map['relationships'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      targetEntities: pulumi.decodeOptionalInput(
        map['targetEntities'],
        (value) => pulumi.decodeObjectList(value, MapperTable.fromMap),
      ),
    );
  }
}
