// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sql_connection_info_response.dart';

/// Input for the task that validates connection to Azure SQL DB and target server requirements
class const ConnectToTargetSqlSqlDbSyncTaskInputResponse({
  /// Connection information for source SQL Server
  required final pulumi.Input<SqlConnectionInfoResponse> sourceConnectionInfo,

  /// Connection information for target SQL DB
  required final pulumi.Input<SqlConnectionInfoResponse> targetConnectionInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'sourceConnectionInfo':
          pulumi.Input.mapInputValue<
            SqlConnectionInfoResponse,
            Map<String, dynamic>
          >(sourceConnectionInfo, (value) => value.toMap()),
      'targetConnectionInfo':
          pulumi.Input.mapInputValue<
            SqlConnectionInfoResponse,
            Map<String, dynamic>
          >(targetConnectionInfo, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sourceConnectionInfo: pulumi.decodeObjectInput(
        map['sourceConnectionInfo'],
        SqlConnectionInfoResponse.fromMap,
      ),
      targetConnectionInfo: pulumi.decodeObjectInput(
        map['targetConnectionInfo'],
        SqlConnectionInfoResponse.fromMap,
      ),
    );
  }
}
