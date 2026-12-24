// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mapper_connection.dart';
import 'mapper_table.dart';

/// A object which contains list of tables and connection details for a source connection.
class const MapperSourceConnectionsInfo({
  /// Source connection details.
  final pulumi.Input<MapperConnection?>? connection,

  /// List of source tables for a source connection.
  final pulumi.Input<List<MapperTable>?>? sourceEntities,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connection':
          ?pulumi.Input.mapOptionalInputValue<
            MapperConnection,
            Map<String, dynamic>
          >(connection, (value) => value.toMap()),
      'sourceEntities':
          ?pulumi.Input.mapOptionalInputValue<
            List<MapperTable>,
            List<Map<String, dynamic>>
          >(
            sourceEntities,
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
      sourceEntities: pulumi.decodeOptionalInput(
        map['sourceEntities'],
        (value) => pulumi.decodeObjectList(value, MapperTable.fromMap),
      ),
    );
  }
}
