// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mysql_column_response.dart';

/// MySQL table.
class const MysqlTableResponse({
  /// MySQL columns in the database. When unspecified as part of include/exclude objects, includes/excludes everything.
  required final pulumi.Input<List<MysqlColumnResponse>> mysqlColumns,

  /// Table name.
  required final pulumi.Input<String> table,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mysqlColumns':
          pulumi.Input.mapInputValue<
            List<MysqlColumnResponse>,
            List<Map<String, dynamic>>
          >(
            mysqlColumns,
            (value) =>
                pulumi.Input.encodeList<
                  MysqlColumnResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'table': table,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mysqlColumns: pulumi.decodeInput(
        map['mysqlColumns'],
        (value) => pulumi.decodeObjectList(value, MysqlColumnResponse.fromMap),
      ),
      table: pulumi.decodeInput(map['table'], pulumi.decodeString),
    );
  }
}
