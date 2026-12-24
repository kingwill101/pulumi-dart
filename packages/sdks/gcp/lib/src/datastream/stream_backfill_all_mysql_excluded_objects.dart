// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stream_backfill_all_mysql_excluded_objects_mysql_database.dart';

class const StreamBackfillAllMysqlExcludedObjects({
  /// MySQL databases on the server
  /// Structure is documented below.
  required final pulumi.Input<
    List<StreamBackfillAllMysqlExcludedObjectsMysqlDatabase>
  >
  mysqlDatabases,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mysqlDatabases':
          pulumi.Input.mapInputValue<
            List<StreamBackfillAllMysqlExcludedObjectsMysqlDatabase>,
            List<Map<String, dynamic>>
          >(
            mysqlDatabases,
            (value) =>
                pulumi.Input.encodeList<
                  StreamBackfillAllMysqlExcludedObjectsMysqlDatabase,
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
          StreamBackfillAllMysqlExcludedObjectsMysqlDatabase.fromMap,
        ),
      ),
    );
  }
}
