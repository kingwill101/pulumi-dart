// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'blob_share.dart';
import 'file_share.dart';
import 'migrate_sql_server_sql_midatabase_input.dart';
import 'sql_connection_info.dart';

/// Input for task that migrates SQL Server databases to Azure SQL Database Managed Instance.
class const MigrateSqlServerSqlMITaskInput({
  /// Azure Active Directory domain name in the format of 'contoso.com' for federated Azure AD or 'contoso.onmicrosoft.com' for managed domain, required if and only if Windows logins are selected
  final pulumi.Input<String?>? aadDomainName,

  /// SAS URI of Azure Storage Account Container to be used for storing backup files.
  required final pulumi.Input<BlobShare> backupBlobShare,

  /// Backup file share information for all selected databases.
  final pulumi.Input<FileShare?>? backupFileShare,

  /// Backup Mode to specify whether to use existing backup or create new backup. If using existing backups, backup file paths are required to be provided in selectedDatabases.
  final pulumi.Input<dynamic>? backupMode,

  /// encrypted key for secure fields
  final pulumi.Input<String?>? encryptedKeyForSecureFields,

  /// Agent Jobs to migrate.
  final pulumi.Input<List<String>?>? selectedAgentJobs,

  /// Databases to migrate
  required final pulumi.Input<List<MigrateSqlServerSqlMIDatabaseInput>>
  selectedDatabases,

  /// Logins to migrate.
  final pulumi.Input<List<String>?>? selectedLogins,

  /// Information for connecting to source
  required final pulumi.Input<SqlConnectionInfo> sourceConnectionInfo,

  /// Date and time relative to UTC when the migration was started on
  final pulumi.Input<String?>? startedOn,

  /// Information for connecting to target
  required final pulumi.Input<SqlConnectionInfo> targetConnectionInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aadDomainName': ?aadDomainName,
      'backupBlobShare':
          pulumi.Input.mapInputValue<BlobShare, Map<String, dynamic>>(
            backupBlobShare,
            (value) => value.toMap(),
          ),
      'backupFileShare':
          ?pulumi.Input.mapOptionalInputValue<FileShare, Map<String, dynamic>>(
            backupFileShare,
            (value) => value.toMap(),
          ),
      'backupMode': ?backupMode,
      'encryptedKeyForSecureFields': ?encryptedKeyForSecureFields,
      'selectedAgentJobs': ?selectedAgentJobs,
      'selectedDatabases':
          pulumi.Input.mapInputValue<
            List<MigrateSqlServerSqlMIDatabaseInput>,
            List<Map<String, dynamic>>
          >(
            selectedDatabases,
            (value) =>
                pulumi.Input.encodeList<
                  MigrateSqlServerSqlMIDatabaseInput,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'selectedLogins': ?selectedLogins,
      'sourceConnectionInfo':
          pulumi.Input.mapInputValue<SqlConnectionInfo, Map<String, dynamic>>(
            sourceConnectionInfo,
            (value) => value.toMap(),
          ),
      'startedOn': ?startedOn,
      'targetConnectionInfo':
          pulumi.Input.mapInputValue<SqlConnectionInfo, Map<String, dynamic>>(
            targetConnectionInfo,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aadDomainName: pulumi.decodeOptionalInput(
        map['aadDomainName'],
        pulumi.decodeString,
      ),
      backupBlobShare: pulumi.decodeObjectInput(
        map['backupBlobShare'],
        BlobShare.fromMap,
      ),
      backupFileShare: pulumi.decodeOptionalObjectInput(
        map['backupFileShare'],
        FileShare.fromMap,
      ),
      backupMode: pulumi.decodeOptionalInput(
        map['backupMode'],
        (value) => value,
      ),
      encryptedKeyForSecureFields: pulumi.decodeOptionalInput(
        map['encryptedKeyForSecureFields'],
        pulumi.decodeString,
      ),
      selectedAgentJobs: pulumi.decodeOptionalInput(
        map['selectedAgentJobs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      selectedDatabases: pulumi.decodeInput(
        map['selectedDatabases'],
        (value) => pulumi.decodeObjectList(
          value,
          MigrateSqlServerSqlMIDatabaseInput.fromMap,
        ),
      ),
      selectedLogins: pulumi.decodeOptionalInput(
        map['selectedLogins'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sourceConnectionInfo: pulumi.decodeObjectInput(
        map['sourceConnectionInfo'],
        SqlConnectionInfo.fromMap,
      ),
      startedOn: pulumi.decodeOptionalInput(
        map['startedOn'],
        pulumi.decodeString,
      ),
      targetConnectionInfo: pulumi.decodeObjectInput(
        map['targetConnectionInfo'],
        SqlConnectionInfo.fromMap,
      ),
    );
  }
}
