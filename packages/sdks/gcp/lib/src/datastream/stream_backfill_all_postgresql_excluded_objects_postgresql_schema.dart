// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stream_backfill_all_postgresql_excluded_objects_postgresql_schema_postgresql_table.dart';

class const StreamBackfillAllPostgresqlExcludedObjectsPostgresqlSchema({
  /// Tables in the schema.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      StreamBackfillAllPostgresqlExcludedObjectsPostgresqlSchemaPostgresqlTable
    >?
  >?
  postgresqlTables,

  /// Database name.
  required final pulumi.Input<String> schema,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'postgresqlTables':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              StreamBackfillAllPostgresqlExcludedObjectsPostgresqlSchemaPostgresqlTable
            >,
            List<Map<String, dynamic>>
          >(
            postgresqlTables,
            (value) =>
                pulumi.Input.encodeList<
                  StreamBackfillAllPostgresqlExcludedObjectsPostgresqlSchemaPostgresqlTable,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'schema': schema,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      postgresqlTables: pulumi.decodeOptionalInput(
        map['postgresqlTables'],
        (value) => pulumi.decodeObjectList(
          value,
          StreamBackfillAllPostgresqlExcludedObjectsPostgresqlSchemaPostgresqlTable
              .fromMap,
        ),
      ),
      schema: pulumi.decodeInput(map['schema'], pulumi.decodeString),
    );
  }
}
