// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mysql_database_response.dart';

/// MySQL database structure
class const MysqlRdbmsResponse({
  /// Mysql databases on the server
  required final pulumi.Input<List<MysqlDatabaseResponse>> mysqlDatabases,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mysqlDatabases':
          pulumi.Input.mapInputValue<
            List<MysqlDatabaseResponse>,
            List<Map<String, dynamic>>
          >(
            mysqlDatabases,
            (value) =>
                pulumi.Input.encodeList<
                  MysqlDatabaseResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mysqlDatabases: pulumi.decodeInput(
        map['mysqlDatabases'],
        (value) =>
            pulumi.decodeObjectList(value, MysqlDatabaseResponse.fromMap),
      ),
    );
  }
}
