// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'blob_share_response.dart';
import 'file_share_response.dart';
import 'migrate_sql_server_sql_midatabase_input_response.dart';
import 'sql_connection_info_response.dart';

/// Input for task that migrates SQL Server databases to Azure SQL Database Managed Instance.
class const MigrateSqlServerSqlMITaskInputResponse({
  /// Azure Active Directory domain name in the format of 'contoso.com' for federated Azure AD or 'contoso.onmicrosoft.com' for managed domain, required if and only if Windows logins are selected
  final pulumi.Input<String?>? aadDomainName,

  /// SAS URI of Azure Storage Account Container to be used for storing backup files.
  required final pulumi.Input<BlobShareResponse> backupBlobShare,

  /// Backup file share information for all selected databases.
  final pulumi.Input<FileShareResponse?>? backupFileShare,

  /// Backup Mode to specify whether to use existing backup or create new backup. If using existing backups, backup file paths are required to be provided in selectedDatabases.
  final pulumi.Input<String?>? backupMode,

  /// encrypted key for secure fields
  final pulumi.Input<String?>? encryptedKeyForSecureFields,

  /// Agent Jobs to migrate.
  final pulumi.Input<List<String>?>? selectedAgentJobs,

  /// Databases to migrate
  required final pulumi.Input<List<MigrateSqlServerSqlMIDatabaseInputResponse>>
  selectedDatabases,

  /// Logins to migrate.
  final pulumi.Input<List<String>?>? selectedLogins,

  /// Information for connecting to source
  required final pulumi.Input<SqlConnectionInfoResponse> sourceConnectionInfo,

  /// Date and time relative to UTC when the migration was started on
  final pulumi.Input<String?>? startedOn,

  /// Information for connecting to target
  required final pulumi.Input<SqlConnectionInfoResponse> targetConnectionInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aadDomainName': ?aadDomainName,
      'backupBlobShare':
          pulumi.Input.mapInputValue<BlobShareResponse, Map<String, dynamic>>(
            backupBlobShare,
            (value) => value.toMap(),
          ),
      'backupFileShare':
          ?pulumi.Input.mapOptionalInputValue<
            FileShareResponse,
            Map<String, dynamic>
          >(backupFileShare, (value) => value.toMap()),
      'backupMode': ?backupMode,
      'encryptedKeyForSecureFields': ?encryptedKeyForSecureFields,
      'selectedAgentJobs': ?selectedAgentJobs,
      'selectedDatabases':
          pulumi.Input.mapInputValue<
            List<MigrateSqlServerSqlMIDatabaseInputResponse>,
            List<Map<String, dynamic>>
          >(
            selectedDatabases,
            (value) =>
                pulumi.Input.encodeList<
                  MigrateSqlServerSqlMIDatabaseInputResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'selectedLogins': ?selectedLogins,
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
        BlobShareResponse.fromMap,
      ),
      backupFileShare: pulumi.decodeOptionalObjectInput(
        map['backupFileShare'],
        FileShareResponse.fromMap,
      ),
      backupMode: pulumi.decodeOptionalInput(
        map['backupMode'],
        pulumi.decodeString,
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
          MigrateSqlServerSqlMIDatabaseInputResponse.fromMap,
        ),
      ),
      selectedLogins: pulumi.decodeOptionalInput(
        map['selectedLogins'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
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
    );
  }
}
