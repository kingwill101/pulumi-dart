// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sql_connection_info.dart';
import 'ssis_migration_info.dart';

/// Input for task that migrates SSIS packages from SQL Server to Azure SQL Database Managed Instance.
class const MigrateSsisTaskInput({
  /// Information for connecting to source
  required final pulumi.Input<SqlConnectionInfo> sourceConnectionInfo,

  /// SSIS package migration information.
  required final pulumi.Input<SsisMigrationInfo> ssisMigrationInfo,

  /// Information for connecting to target
  required final pulumi.Input<SqlConnectionInfo> targetConnectionInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'sourceConnectionInfo':
          pulumi.Input.mapInputValue<SqlConnectionInfo, Map<String, dynamic>>(
            sourceConnectionInfo,
            (value) => value.toMap(),
          ),
      'ssisMigrationInfo':
          pulumi.Input.mapInputValue<SsisMigrationInfo, Map<String, dynamic>>(
            ssisMigrationInfo,
            (value) => value.toMap(),
          ),
      'targetConnectionInfo':
          pulumi.Input.mapInputValue<SqlConnectionInfo, Map<String, dynamic>>(
            targetConnectionInfo,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sourceConnectionInfo: pulumi.decodeObjectInput(
        map['sourceConnectionInfo'],
        SqlConnectionInfo.fromMap,
      ),
      ssisMigrationInfo: pulumi.decodeObjectInput(
        map['ssisMigrationInfo'],
        SsisMigrationInfo.fromMap,
      ),
      targetConnectionInfo: pulumi.decodeObjectInput(
        map['targetConnectionInfo'],
        SqlConnectionInfo.fromMap,
      ),
    );
  }
}
