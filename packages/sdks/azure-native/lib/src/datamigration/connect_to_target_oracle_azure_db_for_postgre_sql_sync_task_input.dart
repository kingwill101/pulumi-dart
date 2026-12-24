// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'postgre_sql_connection_info.dart';

/// Input for the task that validates connection to Azure Database for PostgreSQL and target server requirements for Oracle source.
class const ConnectToTargetOracleAzureDbForPostgreSqlSyncTaskInput({
  /// Connection information for target Azure Database for PostgreSQL server
  required final pulumi.Input<PostgreSqlConnectionInfo> targetConnectionInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'targetConnectionInfo':
          pulumi.Input.mapInputValue<
            PostgreSqlConnectionInfo,
            Map<String, dynamic>
          >(targetConnectionInfo, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      targetConnectionInfo: pulumi.decodeObjectInput(
        map['targetConnectionInfo'],
        PostgreSqlConnectionInfo.fromMap,
      ),
    );
  }
}
