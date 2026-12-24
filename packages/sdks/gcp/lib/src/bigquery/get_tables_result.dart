// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_tables_table.dart';

/// Result data returned by getTables.
class const GetTablesResult({
  final String? datasetId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? project,

  /// A list of all retrieved BigQuery tables. Structure is defined below.
  final List<GetTablesTable>? tables,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datasetId': ?datasetId,
      'id': ?id,
      'project': ?project,
      'tables': ?switch (tables) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetTablesTable, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datasetId: pulumi.decodeOptional(map['datasetId'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      tables: pulumi.decodeOptional(
        map['tables'],
        (value) => pulumi.decodeObjectList(value, GetTablesTable.fromMap),
      ),
    );
  }
}
