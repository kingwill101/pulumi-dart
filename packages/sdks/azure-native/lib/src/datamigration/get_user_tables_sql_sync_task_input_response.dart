// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sql_connection_info_response.dart';

/// Input for the task that collects user tables for the given list of databases
class const GetUserTablesSqlSyncTaskInputResponse({
  /// List of source database names to collect tables for
  required final pulumi.Input<List<String>> selectedSourceDatabases,

  /// List of target database names to collect tables for
  required final pulumi.Input<List<String>> selectedTargetDatabases,

  /// Connection information for SQL Server
  required final pulumi.Input<SqlConnectionInfoResponse> sourceConnectionInfo,

  /// Connection information for SQL DB
  required final pulumi.Input<SqlConnectionInfoResponse> targetConnectionInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'selectedSourceDatabases': selectedSourceDatabases,
      'selectedTargetDatabases': selectedTargetDatabases,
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
      selectedSourceDatabases: pulumi.decodeInput(
        map['selectedSourceDatabases'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      selectedTargetDatabases: pulumi.decodeInput(
        map['selectedTargetDatabases'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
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
