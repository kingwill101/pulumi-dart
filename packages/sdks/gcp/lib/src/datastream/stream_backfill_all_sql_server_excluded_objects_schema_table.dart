// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stream_backfill_all_sql_server_excluded_objects_schema_table_column.dart';

class const StreamBackfillAllSqlServerExcludedObjectsSchemaTable({
  /// Spanner columns in the table. When unspecified as part of include/exclude objects, includes/excludes everything.
  /// Structure is documented below.
  final pulumi.Input<
    List<StreamBackfillAllSqlServerExcludedObjectsSchemaTableColumn>?
  >?
  columns,

  /// Table name.
  required final pulumi.Input<String> table,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'columns':
          ?pulumi.Input.mapOptionalInputValue<
            List<StreamBackfillAllSqlServerExcludedObjectsSchemaTableColumn>,
            List<Map<String, dynamic>>
          >(
            columns,
            (value) =>
                pulumi.Input.encodeList<
                  StreamBackfillAllSqlServerExcludedObjectsSchemaTableColumn,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'table': table,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      columns: pulumi.decodeOptionalInput(
        map['columns'],
        (value) => pulumi.decodeObjectList(
          value,
          StreamBackfillAllSqlServerExcludedObjectsSchemaTableColumn.fromMap,
        ),
      ),
      table: pulumi.decodeInput(map['table'], pulumi.decodeString),
    );
  }
}
