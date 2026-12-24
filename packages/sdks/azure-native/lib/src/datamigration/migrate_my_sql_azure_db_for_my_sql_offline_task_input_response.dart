// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'migrate_my_sql_azure_db_for_my_sql_offline_database_input_response.dart';
import 'my_sql_connection_info_response.dart';

/// Input for the task that migrates MySQL databases to Azure Database for MySQL for offline migrations
class MigrateMySqlAzureDbForMySqlOfflineTaskInputResponse {
  /// encrypted key for secure fields
  final pulumi.Input<String?>? encryptedKeyForSecureFields;

  /// Setting to set the source server read only
  final pulumi.Input<bool?>? makeSourceServerReadOnly;

  /// Optional parameters for fine tuning the data transfer rate during migration
  final pulumi.Input<Map<String, String>?>? optionalAgentSettings;

  /// Databases to migrate
  final pulumi.Input<
    List<MigrateMySqlAzureDbForMySqlOfflineDatabaseInputResponse>
  >
  selectedDatabases;

  /// Connection information for source MySQL
  final pulumi.Input<MySqlConnectionInfoResponse> sourceConnectionInfo;

  /// Parameter to specify when the migration started
  final pulumi.Input<String?>? startedOn;

  /// Connection information for target Azure Database for MySQL
  final pulumi.Input<MySqlConnectionInfoResponse> targetConnectionInfo;

  /// Creates a new [MigrateMySqlAzureDbForMySqlOfflineTaskInputResponse].
  /// [encryptedKeyForSecureFields] encrypted key for secure fields
  /// [makeSourceServerReadOnly] Setting to set the source server read only
  /// [optionalAgentSettings] Optional parameters for fine tuning the data transfer rate during migration
  /// [selectedDatabases] Databases to migrate
  /// [sourceConnectionInfo] Connection information for source MySQL
  /// [startedOn] Parameter to specify when the migration started
  /// [targetConnectionInfo] Connection information for target Azure Database for MySQL
  new({
    this.encryptedKeyForSecureFields,
    pulumi.Input<bool?>? makeSourceServerReadOnly,
    this.optionalAgentSettings,
    required this.selectedDatabases,
    required this.sourceConnectionInfo,
    this.startedOn,
    required this.targetConnectionInfo,
  }) : makeSourceServerReadOnly =
           makeSourceServerReadOnly ?? pulumi.Input.fromValue(false);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encryptedKeyForSecureFields': ?encryptedKeyForSecureFields,
      'makeSourceServerReadOnly': ?makeSourceServerReadOnly,
      'optionalAgentSettings': ?optionalAgentSettings,
      'selectedDatabases':
          pulumi.Input.mapInputValue<
            List<MigrateMySqlAzureDbForMySqlOfflineDatabaseInputResponse>,
            List<Map<String, dynamic>>
          >(
            selectedDatabases,
            (value) =>
                pulumi.Input.encodeList<
                  MigrateMySqlAzureDbForMySqlOfflineDatabaseInputResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sourceConnectionInfo':
          pulumi.Input.mapInputValue<
            MySqlConnectionInfoResponse,
            Map<String, dynamic>
          >(sourceConnectionInfo, (value) => value.toMap()),
      'startedOn': ?startedOn,
      'targetConnectionInfo':
          pulumi.Input.mapInputValue<
            MySqlConnectionInfoResponse,
            Map<String, dynamic>
          >(targetConnectionInfo, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encryptedKeyForSecureFields: pulumi.decodeOptionalInput(
        map['encryptedKeyForSecureFields'],
        pulumi.decodeString,
      ),
      makeSourceServerReadOnly: pulumi.decodeOptionalInput(
        map['makeSourceServerReadOnly'],
        pulumi.decodeBool,
      ),
      optionalAgentSettings: pulumi.decodeOptionalInput(
        map['optionalAgentSettings'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      selectedDatabases: pulumi.decodeInput(
        map['selectedDatabases'],
        (value) => pulumi.decodeObjectList(
          value,
          MigrateMySqlAzureDbForMySqlOfflineDatabaseInputResponse.fromMap,
        ),
      ),
      sourceConnectionInfo: pulumi.decodeObjectInput(
        map['sourceConnectionInfo'],
        MySqlConnectionInfoResponse.fromMap,
      ),
      startedOn: pulumi.decodeOptionalInput(
        map['startedOn'],
        pulumi.decodeString,
      ),
      targetConnectionInfo: pulumi.decodeObjectInput(
        map['targetConnectionInfo'],
        MySqlConnectionInfoResponse.fromMap,
      ),
    );
  }
}
