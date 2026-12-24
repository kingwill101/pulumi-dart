// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stream_source_config_mysql_source_config_exclude_objects_mysql_database.dart';

class const StreamSourceConfigMysqlSourceConfigExcludeObjects({
  /// MySQL databases on the server
  /// Structure is documented below.
  required final pulumi.Input<
    List<StreamSourceConfigMysqlSourceConfigExcludeObjectsMysqlDatabase>
  >
  mysqlDatabases,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mysqlDatabases':
          pulumi.Input.mapInputValue<
            List<
              StreamSourceConfigMysqlSourceConfigExcludeObjectsMysqlDatabase
            >,
            List<Map<String, dynamic>>
          >(
            mysqlDatabases,
            (value) =>
                pulumi.Input.encodeList<
                  StreamSourceConfigMysqlSourceConfigExcludeObjectsMysqlDatabase,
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
          StreamSourceConfigMysqlSourceConfigExcludeObjectsMysqlDatabase
              .fromMap,
        ),
      ),
    );
  }
}
