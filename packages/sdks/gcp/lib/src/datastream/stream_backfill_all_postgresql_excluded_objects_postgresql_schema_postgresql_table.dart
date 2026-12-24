// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stream_backfill_all_postgresql_excluded_objects_postgresql_schema_postgresql_table_postgresql_column.dart';

class const StreamBackfillAllPostgresqlExcludedObjectsPostgresqlSchemaPostgresqlTable({
  /// PostgreSQL columns in the schema. When unspecified as part of include/exclude objects, includes/excludes everything.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      StreamBackfillAllPostgresqlExcludedObjectsPostgresqlSchemaPostgresqlTablePostgresqlColumn
    >?
  >?
  postgresqlColumns,

  /// Table name.
  required final pulumi.Input<String> table,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'postgresqlColumns':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              StreamBackfillAllPostgresqlExcludedObjectsPostgresqlSchemaPostgresqlTablePostgresqlColumn
            >,
            List<Map<String, dynamic>>
          >(
            postgresqlColumns,
            (value) =>
                pulumi.Input.encodeList<
                  StreamBackfillAllPostgresqlExcludedObjectsPostgresqlSchemaPostgresqlTablePostgresqlColumn,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'table': table,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      postgresqlColumns: pulumi.decodeOptionalInput(
        map['postgresqlColumns'],
        (value) => pulumi.decodeObjectList(
          value,
          StreamBackfillAllPostgresqlExcludedObjectsPostgresqlSchemaPostgresqlTablePostgresqlColumn
              .fromMap,
        ),
      ),
      table: pulumi.decodeInput(map['table'], pulumi.decodeString),
    );
  }
}
