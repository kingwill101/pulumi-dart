// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stream_backfill_all_mysql_excluded_objects_mysql_database_mysql_table_mysql_column.dart';

class const StreamBackfillAllMysqlExcludedObjectsMysqlDatabaseMysqlTable({
  /// MySQL columns in the schema. When unspecified as part of include/exclude objects, includes/excludes everything.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      StreamBackfillAllMysqlExcludedObjectsMysqlDatabaseMysqlTableMysqlColumn
    >?
  >?
  mysqlColumns,

  /// Table name.
  required final pulumi.Input<String> table,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mysqlColumns':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              StreamBackfillAllMysqlExcludedObjectsMysqlDatabaseMysqlTableMysqlColumn
            >,
            List<Map<String, dynamic>>
          >(
            mysqlColumns,
            (value) =>
                pulumi.Input.encodeList<
                  StreamBackfillAllMysqlExcludedObjectsMysqlDatabaseMysqlTableMysqlColumn,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'table': table,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mysqlColumns: pulumi.decodeOptionalInput(
        map['mysqlColumns'],
        (value) => pulumi.decodeObjectList(
          value,
          StreamBackfillAllMysqlExcludedObjectsMysqlDatabaseMysqlTableMysqlColumn
              .fromMap,
        ),
      ),
      table: pulumi.decodeInput(map['table'], pulumi.decodeString),
    );
  }
}
