// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mysql_database.dart';

/// MySQL database structure
class const MysqlRdbms({
  /// Mysql databases on the server
  final pulumi.Input<List<MysqlDatabase>?>? mysqlDatabases,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mysqlDatabases':
          ?pulumi.Input.mapOptionalInputValue<
            List<MysqlDatabase>,
            List<Map<String, dynamic>>
          >(
            mysqlDatabases,
            (value) =>
                pulumi.Input.encodeList<MysqlDatabase, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mysqlDatabases: pulumi.decodeOptionalInput(
        map['mysqlDatabases'],
        (value) => pulumi.decodeObjectList(value, MysqlDatabase.fromMap),
      ),
    );
  }
}
