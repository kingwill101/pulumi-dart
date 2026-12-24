// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sql_connection_info_response.dart';
import 'ssis_migration_info_response.dart';

/// Input for task that migrates SSIS packages from SQL Server to Azure SQL Database Managed Instance.
class const MigrateSsisTaskInputResponse({
  /// Information for connecting to source
  required final pulumi.Input<SqlConnectionInfoResponse> sourceConnectionInfo,

  /// SSIS package migration information.
  required final pulumi.Input<SsisMigrationInfoResponse> ssisMigrationInfo,

  /// Information for connecting to target
  required final pulumi.Input<SqlConnectionInfoResponse> targetConnectionInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'sourceConnectionInfo':
          pulumi.Input.mapInputValue<
            SqlConnectionInfoResponse,
            Map<String, dynamic>
          >(sourceConnectionInfo, (value) => value.toMap()),
      'ssisMigrationInfo':
          pulumi.Input.mapInputValue<
            SsisMigrationInfoResponse,
            Map<String, dynamic>
          >(ssisMigrationInfo, (value) => value.toMap()),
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
      ssisMigrationInfo: pulumi.decodeObjectInput(
        map['ssisMigrationInfo'],
        SsisMigrationInfoResponse.fromMap,
      ),
      targetConnectionInfo: pulumi.decodeObjectInput(
        map['targetConnectionInfo'],
        SqlConnectionInfoResponse.fromMap,
      ),
    );
  }
}
