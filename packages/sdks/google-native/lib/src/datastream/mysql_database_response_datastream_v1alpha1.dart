// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mysql_table_response_datastream_v1alpha1.dart';

/// MySQL database.
class const MysqlDatabaseResponseDatastreamV1alpha1({
  /// Database name.
  required final pulumi.Input<String> databaseName,

  /// Tables in the database.
  required final pulumi.Input<List<MysqlTableResponseDatastreamV1alpha1>>
  mysqlTables,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseName': databaseName,
      'mysqlTables':
          pulumi.Input.mapInputValue<
            List<MysqlTableResponseDatastreamV1alpha1>,
            List<Map<String, dynamic>>
          >(
            mysqlTables,
            (value) =>
                pulumi.Input.encodeList<
                  MysqlTableResponseDatastreamV1alpha1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseName: pulumi.decodeInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      mysqlTables: pulumi.decodeInput(
        map['mysqlTables'],
        (value) => pulumi.decodeObjectList(
          value,
          MysqlTableResponseDatastreamV1alpha1.fromMap,
        ),
      ),
    );
  }
}
