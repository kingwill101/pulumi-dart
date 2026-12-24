// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mysql_database_response_datastream_v1alpha1.dart';

/// MySQL database structure
class const MysqlRdbmsResponseDatastreamV1alpha1({
  /// Mysql databases on the server
  required final pulumi.Input<List<MysqlDatabaseResponseDatastreamV1alpha1>>
  mysqlDatabases,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mysqlDatabases':
          pulumi.Input.mapInputValue<
            List<MysqlDatabaseResponseDatastreamV1alpha1>,
            List<Map<String, dynamic>>
          >(
            mysqlDatabases,
            (value) =>
                pulumi.Input.encodeList<
                  MysqlDatabaseResponseDatastreamV1alpha1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mysqlDatabases: pulumi.decodeInput(
        map['mysqlDatabases'],
        (value) => pulumi.decodeObjectList(
          value,
          MysqlDatabaseResponseDatastreamV1alpha1.fromMap,
        ),
      ),
    );
  }
}
