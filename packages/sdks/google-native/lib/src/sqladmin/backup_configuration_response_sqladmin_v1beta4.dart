// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backup_retention_settings_response_sqladmin_v1beta4.dart';

/// Database instance backup configuration.
class const BackupConfigurationResponseSqladminV1beta4({
  /// Backup retention settings.
  required final pulumi.Input<BackupRetentionSettingsResponseSqladminV1beta4>
  backupRetentionSettings,

  /// (MySQL only) Whether binary log is enabled. If backup configuration is disabled, binarylog must be disabled as well.
  required final pulumi.Input<bool> binaryLogEnabled,

  /// Whether this configuration is enabled.
  required final pulumi.Input<bool> enabled,

  /// This is always `sql#backupConfiguration`.
  required final pulumi.Input<String> kind,

  /// Location of the backup
  required final pulumi.Input<String> location,

  /// Whether point in time recovery is enabled.
  required final pulumi.Input<bool> pointInTimeRecoveryEnabled,

  /// Reserved for future use.
  required final pulumi.Input<bool> replicationLogArchivingEnabled,

  /// Start time for the daily backup configuration in UTC timezone in the 24 hour format - `HH:MM`.
  required final pulumi.Input<String> startTime,

  /// The number of days of transaction logs we retain for point in time restore, from 1-7.
  required final pulumi.Input<int> transactionLogRetentionDays,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupRetentionSettings':
          pulumi.Input.mapInputValue<
            BackupRetentionSettingsResponseSqladminV1beta4,
            Map<String, dynamic>
          >(backupRetentionSettings, (value) => value.toMap()),
      'binaryLogEnabled': binaryLogEnabled,
      'enabled': enabled,
      'kind': kind,
      'location': location,
      'pointInTimeRecoveryEnabled': pointInTimeRecoveryEnabled,
      'replicationLogArchivingEnabled': replicationLogArchivingEnabled,
      'startTime': startTime,
      'transactionLogRetentionDays': transactionLogRetentionDays,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupRetentionSettings: pulumi.decodeObjectInput(
        map['backupRetentionSettings'],
        BackupRetentionSettingsResponseSqladminV1beta4.fromMap,
      ),
      binaryLogEnabled: pulumi.decodeInput(
        map['binaryLogEnabled'],
        pulumi.decodeBool,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      pointInTimeRecoveryEnabled: pulumi.decodeInput(
        map['pointInTimeRecoveryEnabled'],
        pulumi.decodeBool,
      ),
      replicationLogArchivingEnabled: pulumi.decodeInput(
        map['replicationLogArchivingEnabled'],
        pulumi.decodeBool,
      ),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
      transactionLogRetentionDays: pulumi.decodeInput(
        map['transactionLogRetentionDays'],
        pulumi.decodeInt,
      ),
    );
  }
}
