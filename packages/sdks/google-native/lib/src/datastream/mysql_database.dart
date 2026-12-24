// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mysql_table.dart';

/// MySQL database.
class const MysqlDatabase({
  /// Database name.
  final pulumi.Input<String?>? database,

  /// Tables in the database.
  final pulumi.Input<List<MysqlTable>?>? mysqlTables,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'database': ?database,
      'mysqlTables':
          ?pulumi.Input.mapOptionalInputValue<
            List<MysqlTable>,
            List<Map<String, dynamic>>
          >(
            mysqlTables,
            (value) =>
                pulumi.Input.encodeList<MysqlTable, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      database: pulumi.decodeOptionalInput(
        map['database'],
        pulumi.decodeString,
      ),
      mysqlTables: pulumi.decodeOptionalInput(
        map['mysqlTables'],
        (value) => pulumi.decodeObjectList(value, MysqlTable.fromMap),
      ),
    );
  }
}
