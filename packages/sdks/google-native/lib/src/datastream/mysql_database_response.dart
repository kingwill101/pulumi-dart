// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mysql_table_response.dart';

/// MySQL database.
class const MysqlDatabaseResponse({
  /// Database name.
  required final pulumi.Input<String> database,

  /// Tables in the database.
  required final pulumi.Input<List<MysqlTableResponse>> mysqlTables,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'database': database,
      'mysqlTables':
          pulumi.Input.mapInputValue<
            List<MysqlTableResponse>,
            List<Map<String, dynamic>>
          >(
            mysqlTables,
            (value) =>
                pulumi.Input.encodeList<
                  MysqlTableResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      database: pulumi.decodeInput(map['database'], pulumi.decodeString),
      mysqlTables: pulumi.decodeInput(
        map['mysqlTables'],
        (value) => pulumi.decodeObjectList(value, MysqlTableResponse.fromMap),
      ),
    );
  }
}
