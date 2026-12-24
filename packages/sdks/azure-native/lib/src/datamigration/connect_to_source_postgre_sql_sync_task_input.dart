// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'postgre_sql_connection_info.dart';

/// Input for the task that validates connection to PostgreSQL and source server requirements
class const ConnectToSourcePostgreSqlSyncTaskInput({
  /// Connection information for source PostgreSQL server
  required final pulumi.Input<PostgreSqlConnectionInfo> sourceConnectionInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'sourceConnectionInfo':
          pulumi.Input.mapInputValue<
            PostgreSqlConnectionInfo,
            Map<String, dynamic>
          >(sourceConnectionInfo, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sourceConnectionInfo: pulumi.decodeObjectInput(
        map['sourceConnectionInfo'],
        PostgreSqlConnectionInfo.fromMap,
      ),
    );
  }
}
