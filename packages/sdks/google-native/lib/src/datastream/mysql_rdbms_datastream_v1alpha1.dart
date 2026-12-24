// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mysql_database_datastream_v1alpha1.dart';

/// MySQL database structure
class const MysqlRdbmsDatastreamV1alpha1({
  /// Mysql databases on the server
  final pulumi.Input<List<MysqlDatabaseDatastreamV1alpha1>?>? mysqlDatabases,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mysqlDatabases':
          ?pulumi.Input.mapOptionalInputValue<
            List<MysqlDatabaseDatastreamV1alpha1>,
            List<Map<String, dynamic>>
          >(
            mysqlDatabases,
            (value) =>
                pulumi.Input.encodeList<
                  MysqlDatabaseDatastreamV1alpha1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mysqlDatabases: pulumi.decodeOptionalInput(
        map['mysqlDatabases'],
        (value) => pulumi.decodeObjectList(
          value,
          MysqlDatabaseDatastreamV1alpha1.fromMap,
        ),
      ),
    );
  }
}
