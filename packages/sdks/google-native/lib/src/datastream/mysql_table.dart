// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mysql_column.dart';

/// MySQL table.
class const MysqlTable({
  /// MySQL columns in the database. When unspecified as part of include/exclude objects, includes/excludes everything.
  final pulumi.Input<List<MysqlColumn>?>? mysqlColumns,

  /// Table name.
  final pulumi.Input<String?>? table,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mysqlColumns':
          ?pulumi.Input.mapOptionalInputValue<
            List<MysqlColumn>,
            List<Map<String, dynamic>>
          >(
            mysqlColumns,
            (value) =>
                pulumi.Input.encodeList<MysqlColumn, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'table': ?table,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mysqlColumns: pulumi.decodeOptionalInput(
        map['mysqlColumns'],
        (value) => pulumi.decodeObjectList(value, MysqlColumn.fromMap),
      ),
      table: pulumi.decodeOptionalInput(map['table'], pulumi.decodeString),
    );
  }
}
