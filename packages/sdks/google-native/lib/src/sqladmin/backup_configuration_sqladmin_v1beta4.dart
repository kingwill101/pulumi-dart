// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backup_retention_settings_sqladmin_v1beta4.dart';

/// Database instance backup configuration.
class const BackupConfigurationSqladminV1beta4({
  /// Backup retention settings.
  final pulumi.Input<BackupRetentionSettingsSqladminV1beta4?>?
  backupRetentionSettings,

  /// (MySQL only) Whether binary log is enabled. If backup configuration is disabled, binarylog must be disabled as well.
  final pulumi.Input<bool?>? binaryLogEnabled,

  /// Whether this configuration is enabled.
  final pulumi.Input<bool?>? enabled,

  /// This is always `sql#backupConfiguration`.
  final pulumi.Input<String?>? kind,

  /// Location of the backup
  final pulumi.Input<String?>? location,

  /// Whether point in time recovery is enabled.
  final pulumi.Input<bool?>? pointInTimeRecoveryEnabled,

  /// Reserved for future use.
  final pulumi.Input<bool?>? replicationLogArchivingEnabled,

  /// Start time for the daily backup configuration in UTC timezone in the 24 hour format - `HH:MM`.
  final pulumi.Input<String?>? startTime,

  /// The number of days of transaction logs we retain for point in time restore, from 1-7.
  final pulumi.Input<int?>? transactionLogRetentionDays,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupRetentionSettings':
          ?pulumi.Input.mapOptionalInputValue<
            BackupRetentionSettingsSqladminV1beta4,
            Map<String, dynamic>
          >(backupRetentionSettings, (value) => value.toMap()),
      'binaryLogEnabled': ?binaryLogEnabled,
      'enabled': ?enabled,
      'kind': ?kind,
      'location': ?location,
      'pointInTimeRecoveryEnabled': ?pointInTimeRecoveryEnabled,
      'replicationLogArchivingEnabled': ?replicationLogArchivingEnabled,
      'startTime': ?startTime,
      'transactionLogRetentionDays': ?transactionLogRetentionDays,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupRetentionSettings: pulumi.decodeOptionalObjectInput(
        map['backupRetentionSettings'],
        BackupRetentionSettingsSqladminV1beta4.fromMap,
      ),
      binaryLogEnabled: pulumi.decodeOptionalInput(
        map['binaryLogEnabled'],
        pulumi.decodeBool,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      pointInTimeRecoveryEnabled: pulumi.decodeOptionalInput(
        map['pointInTimeRecoveryEnabled'],
        pulumi.decodeBool,
      ),
      replicationLogArchivingEnabled: pulumi.decodeOptionalInput(
        map['replicationLogArchivingEnabled'],
        pulumi.decodeBool,
      ),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
      transactionLogRetentionDays: pulumi.decodeOptionalInput(
        map['transactionLogRetentionDays'],
        pulumi.decodeInt,
      ),
    );
  }
}
