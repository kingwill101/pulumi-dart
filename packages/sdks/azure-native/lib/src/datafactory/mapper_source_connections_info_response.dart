// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mapper_connection_response.dart';
import 'mapper_table_response.dart';

/// A object which contains list of tables and connection details for a source connection.
class const MapperSourceConnectionsInfoResponse({
  /// Source connection details.
  final pulumi.Input<MapperConnectionResponse?>? connection,

  /// List of source tables for a source connection.
  final pulumi.Input<List<MapperTableResponse>?>? sourceEntities,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connection':
          ?pulumi.Input.mapOptionalInputValue<
            MapperConnectionResponse,
            Map<String, dynamic>
          >(connection, (value) => value.toMap()),
      'sourceEntities':
          ?pulumi.Input.mapOptionalInputValue<
            List<MapperTableResponse>,
            List<Map<String, dynamic>>
          >(
            sourceEntities,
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
      sourceEntities: pulumi.decodeOptionalInput(
        map['sourceEntities'],
        (value) => pulumi.decodeObjectList(value, MapperTableResponse.fromMap),
      ),
    );
  }
}
