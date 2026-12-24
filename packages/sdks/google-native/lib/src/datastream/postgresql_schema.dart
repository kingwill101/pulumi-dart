// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'postgresql_table.dart';

/// PostgreSQL schema.
class const PostgresqlSchema({
  /// Tables in the schema.
  final pulumi.Input<List<PostgresqlTable>?>? postgresqlTables,

  /// Schema name.
  final pulumi.Input<String?>? schema,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'postgresqlTables':
          ?pulumi.Input.mapOptionalInputValue<
            List<PostgresqlTable>,
            List<Map<String, dynamic>>
          >(
            postgresqlTables,
            (value) =>
                pulumi.Input.encodeList<PostgresqlTable, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'schema': ?schema,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      postgresqlTables: pulumi.decodeOptionalInput(
        map['postgresqlTables'],
        (value) => pulumi.decodeObjectList(value, PostgresqlTable.fromMap),
      ),
      schema: pulumi.decodeOptionalInput(map['schema'], pulumi.decodeString),
    );
  }
}
