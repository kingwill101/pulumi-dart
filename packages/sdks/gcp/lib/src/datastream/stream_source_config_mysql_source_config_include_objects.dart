// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stream_source_config_mysql_source_config_include_objects_mysql_database.dart';

class const StreamSourceConfigMysqlSourceConfigIncludeObjects({
  /// MySQL databases on the server
  /// Structure is documented below.
  required final pulumi.Input<
    List<StreamSourceConfigMysqlSourceConfigIncludeObjectsMysqlDatabase>
  >
  mysqlDatabases,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mysqlDatabases':
          pulumi.Input.mapInputValue<
            List<
              StreamSourceConfigMysqlSourceConfigIncludeObjectsMysqlDatabase
            >,
            List<Map<String, dynamic>>
          >(
            mysqlDatabases,
            (value) =>
                pulumi.Input.encodeList<
                  StreamSourceConfigMysqlSourceConfigIncludeObjectsMysqlDatabase,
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
          StreamSourceConfigMysqlSourceConfigIncludeObjectsMysqlDatabase
              .fromMap,
        ),
      ),
    );
  }
}
