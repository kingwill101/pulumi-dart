// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'postgresql_column.dart';

/// PostgreSQL table.
class const PostgresqlTable({
  /// PostgreSQL columns in the schema. When unspecified as part of include/exclude objects, includes/excludes everything.
  final pulumi.Input<List<PostgresqlColumn>?>? postgresqlColumns,

  /// Table name.
  final pulumi.Input<String?>? table,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'postgresqlColumns':
          ?pulumi.Input.mapOptionalInputValue<
            List<PostgresqlColumn>,
            List<Map<String, dynamic>>
          >(
            postgresqlColumns,
            (value) =>
                pulumi.Input.encodeList<PostgresqlColumn, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'table': ?table,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      postgresqlColumns: pulumi.decodeOptionalInput(
        map['postgresqlColumns'],
        (value) => pulumi.decodeObjectList(value, PostgresqlColumn.fromMap),
      ),
      table: pulumi.decodeOptionalInput(map['table'], pulumi.decodeString),
    );
  }
}
