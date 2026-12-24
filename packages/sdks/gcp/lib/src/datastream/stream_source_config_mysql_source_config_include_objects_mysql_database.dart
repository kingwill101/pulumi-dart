// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stream_source_config_mysql_source_config_include_objects_mysql_database_mysql_table.dart';

class const StreamSourceConfigMysqlSourceConfigIncludeObjectsMysqlDatabase({
  /// Database name.
  required final pulumi.Input<String> database,

  /// Tables in the database.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      StreamSourceConfigMysqlSourceConfigIncludeObjectsMysqlDatabaseMysqlTable
    >?
  >?
  mysqlTables,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'database': database,
      'mysqlTables':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              StreamSourceConfigMysqlSourceConfigIncludeObjectsMysqlDatabaseMysqlTable
            >,
            List<Map<String, dynamic>>
          >(
            mysqlTables,
            (value) =>
                pulumi.Input.encodeList<
                  StreamSourceConfigMysqlSourceConfigIncludeObjectsMysqlDatabaseMysqlTable,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      database: pulumi.decodeInput(map['database'], pulumi.decodeString),
      mysqlTables: pulumi.decodeOptionalInput(
        map['mysqlTables'],
        (value) => pulumi.decodeObjectList(
          value,
          StreamSourceConfigMysqlSourceConfigIncludeObjectsMysqlDatabaseMysqlTable
              .fromMap,
        ),
      ),
    );
  }
}
