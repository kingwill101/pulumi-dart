// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'migrate_sql_server_sql_db_database_input_response.dart';
import 'migration_validation_options_response.dart';
import 'sql_connection_info_response.dart';

/// Input for the task that migrates on-prem SQL Server databases to Azure SQL Database
class const MigrateSqlServerSqlDbTaskInputResponse({
  /// encrypted key for secure fields
  final pulumi.Input<String?>? encryptedKeyForSecureFields,

  /// Databases to migrate
  required final pulumi.Input<List<MigrateSqlServerSqlDbDatabaseInputResponse>>
  selectedDatabases,

  /// Information for connecting to source
  required final pulumi.Input<SqlConnectionInfoResponse> sourceConnectionInfo,

  /// Date and time relative to UTC when the migration was started on
  final pulumi.Input<String?>? startedOn,

  /// Information for connecting to target
  required final pulumi.Input<SqlConnectionInfoResponse> targetConnectionInfo,

  /// Options for enabling various post migration validations. Available options,
  /// 1.) Data Integrity Check: Performs a checksum based comparison on source and target tables after the migration to ensure the correctness of the data.
  /// 2.) Schema Validation: Performs a thorough schema comparison between the source and target tables and provides a list of differences between the source and target database, 3.) Query Analysis: Executes a set of queries picked up automatically either from the Query Plan Cache or Query Store and execute them and compares the execution time between the source and target database.
  final pulumi.Input<MigrationValidationOptionsResponse?>? validationOptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encryptedKeyForSecureFields': ?encryptedKeyForSecureFields,
      'selectedDatabases':
          pulumi.Input.mapInputValue<
            List<MigrateSqlServerSqlDbDatabaseInputResponse>,
            List<Map<String, dynamic>>
          >(
            selectedDatabases,
            (value) =>
                pulumi.Input.encodeList<
                  MigrateSqlServerSqlDbDatabaseInputResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sourceConnectionInfo':
          pulumi.Input.mapInputValue<
            SqlConnectionInfoResponse,
            Map<String, dynamic>
          >(sourceConnectionInfo, (value) => value.toMap()),
      'startedOn': ?startedOn,
      'targetConnectionInfo':
          pulumi.Input.mapInputValue<
            SqlConnectionInfoResponse,
            Map<String, dynamic>
          >(targetConnectionInfo, (value) => value.toMap()),
      'validationOptions':
          ?pulumi.Input.mapOptionalInputValue<
            MigrationValidationOptionsResponse,
            Map<String, dynamic>
          >(validationOptions, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encryptedKeyForSecureFields: pulumi.decodeOptionalInput(
        map['encryptedKeyForSecureFields'],
        pulumi.decodeString,
      ),
      selectedDatabases: pulumi.decodeInput(
        map['selectedDatabases'],
        (value) => pulumi.decodeObjectList(
          value,
          MigrateSqlServerSqlDbDatabaseInputResponse.fromMap,
        ),
      ),
      sourceConnectionInfo: pulumi.decodeObjectInput(
        map['sourceConnectionInfo'],
        SqlConnectionInfoResponse.fromMap,
      ),
      startedOn: pulumi.decodeOptionalInput(
        map['startedOn'],
        pulumi.decodeString,
      ),
      targetConnectionInfo: pulumi.decodeObjectInput(
        map['targetConnectionInfo'],
        SqlConnectionInfoResponse.fromMap,
      ),
      validationOptions: pulumi.decodeOptionalObjectInput(
        map['validationOptions'],
        MigrationValidationOptionsResponse.fromMap,
      ),
    );
  }
}
