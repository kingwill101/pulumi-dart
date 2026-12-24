// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_mapper_mapping_response.dart';
import 'mapper_connection_response.dart';
import 'mapper_table_response.dart';

/// A object which contains list of tables and connection details for a target connection.
class const MapperTargetConnectionsInfoResponse({
  /// Source connection details.
  final pulumi.Input<MapperConnectionResponse?>? connection,

  /// List of table mappings.
  final pulumi.Input<List<DataMapperMappingResponse>?>? dataMapperMappings,

  /// List of relationship info among the tables.
  final pulumi.Input<List<dynamic>?>? relationships,

  /// List of source tables for a target connection.
  final pulumi.Input<List<MapperTableResponse>?>? targetEntities,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connection':
          ?pulumi.Input.mapOptionalInputValue<
            MapperConnectionResponse,
            Map<String, dynamic>
          >(connection, (value) => value.toMap()),
      'dataMapperMappings':
          ?pulumi.Input.mapOptionalInputValue<
            List<DataMapperMappingResponse>,
            List<Map<String, dynamic>>
          >(
            dataMapperMappings,
            (value) =>
                pulumi.Input.encodeList<
                  DataMapperMappingResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'relationships': ?relationships,
      'targetEntities':
          ?pulumi.Input.mapOptionalInputValue<
            List<MapperTableResponse>,
            List<Map<String, dynamic>>
          >(
            targetEntities,
            (value) =>
                pulumi.Input.encodeList<
                  MapperTableResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connection: pulumi.decodeOptionalObjectInput(
        map['connection'],
        MapperConnectionResponse.fromMap,
      ),
      dataMapperMappings: pulumi.decodeOptionalInput(
        map['dataMapperMappings'],
        (value) =>
            pulumi.decodeObjectList(value, DataMapperMappingResponse.fromMap),
      ),
      relationships: pulumi.decodeOptionalInput(
        map['relationships'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      targetEntities: pulumi.decodeOptionalInput(
        map['targetEntities'],
        (value) => pulumi.decodeObjectList(value, MapperTableResponse.fromMap),
      ),
    );
  }
}
