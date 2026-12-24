// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backup_run_backup_kind_sqladmin_v1beta4.dart';
import 'backup_run_type_sqladmin_v1beta4.dart';
import 'disk_encryption_configuration_sqladmin_v1beta4.dart';
import 'disk_encryption_status_sqladmin_v1beta4.dart';
import 'operation_error_sqladmin_v1beta4.dart';

/// {@template pulumi_sqladmin_v1beta4_backup_run_sqladmin_v1beta4_args_doc}
/// The set of arguments for BackupRun.
/// {@endtemplate}
/// {@macro pulumi_sqladmin_v1beta4_backup_run_sqladmin_v1beta4_args_doc}
class const BackupRunSqladminV1beta4Args({
  /// Specifies the kind of backup, PHYSICAL or DEFAULT_SNAPSHOT.
  final pulumi.Input<BackupRunBackupKindSqladminV1beta4?>? backupKind,

  /// The description of this run, only applicable to on-demand backups.
  final pulumi.Input<String?>? description,

  /// Encryption configuration specific to a backup.
  final pulumi.Input<DiskEncryptionConfigurationSqladminV1beta4?>?
  diskEncryptionConfiguration,

  /// Encryption status specific to a backup.
  final pulumi.Input<DiskEncryptionStatusSqladminV1beta4?>?
  diskEncryptionStatus,

  /// The time the backup operation completed in UTC timezone in [RFC 3339](https://tools.ietf.org/html/rfc3339) format, for example `2012-11-15T16:19:00.094Z`.
  final pulumi.Input<String?>? endTime,

  /// The time the run was enqueued in UTC timezone in [RFC 3339](https://tools.ietf.org/html/rfc3339) format, for example `2012-11-15T16:19:00.094Z`.
  final pulumi.Input<String?>? enqueuedTime,

  /// Information about why the backup operation failed. This is only present if the run has the FAILED status.
  final pulumi.Input<OperationErrorSqladminV1beta4?>? error,

  /// The identifier for this backup run. Unique only for a specific Cloud SQL instance.
  final pulumi.Input<String?>? id,

  /// Name of the database instance.
  required final pulumi.Input<String> instance,

  /// This is always `sql#backupRun`.
  final pulumi.Input<String?>? kind,

  /// Location of the backups.
  final pulumi.Input<String?>? location,
  final pulumi.Input<String?>? project,

  /// The URI of this resource.
  final pulumi.Input<String?>? selfLink,

  /// The time the backup operation actually started in UTC timezone in [RFC 3339](https://tools.ietf.org/html/rfc3339) format, for example `2012-11-15T16:19:00.094Z`.
  final pulumi.Input<String?>? startTime,

  /// Backup time zone to prevent restores to an instance with a different time zone. Now relevant only for SQL Server.
  final pulumi.Input<String?>? timeZone,

  /// The type of this run; can be either "AUTOMATED" or "ON_DEMAND" or "FINAL". This field defaults to "ON_DEMAND" and is ignored, when specified for insert requests.
  final pulumi.Input<BackupRunTypeSqladminV1beta4?>? type,

  /// The start time of the backup window during which this the backup was attempted in [RFC 3339](https://tools.ietf.org/html/rfc3339) format, for example `2012-11-15T16:19:00.094Z`.
  final pulumi.Input<String?>? windowStartTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupKind':
          ?pulumi.Input.mapOptionalInputValue<
            BackupRunBackupKindSqladminV1beta4,
            String
          >(backupKind, (value) => value.wireValue),
      'description': ?description,
      'diskEncryptionConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            DiskEncryptionConfigurationSqladminV1beta4,
            Map<String, dynamic>
          >(diskEncryptionConfiguration, (value) => value.toMap()),
      'diskEncryptionStatus':
          ?pulumi.Input.mapOptionalInputValue<
            DiskEncryptionStatusSqladminV1beta4,
            Map<String, dynamic>
          >(diskEncryptionStatus, (value) => value.toMap()),
      'endTime': ?endTime,
      'enqueuedTime': ?enqueuedTime,
      'error':
          ?pulumi.Input.mapOptionalInputValue<
            OperationErrorSqladminV1beta4,
            Map<String, dynamic>
          >(error, (value) => value.toMap()),
      'id': ?id,
      'instance': instance,
      'kind': ?kind,
      'location': ?location,
      'project': ?project,
      'selfLink': ?selfLink,
      'startTime': ?startTime,
      'timeZone': ?timeZone,
      'type':
          ?pulumi.Input.mapOptionalInputValue<
            BackupRunTypeSqladminV1beta4,
            String
          >(type, (value) => value.wireValue),
      'windowStartTime': ?windowStartTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupKind: pulumi.decodeEnumOptionalInput(
        map['backupKind'],
        BackupRunBackupKindSqladminV1beta4.fromValue,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      diskEncryptionConfiguration: pulumi.decodeOptionalObjectInput(
        map['diskEncryptionConfiguration'],
        DiskEncryptionConfigurationSqladminV1beta4.fromMap,
      ),
      diskEncryptionStatus: pulumi.decodeOptionalObjectInput(
        map['diskEncryptionStatus'],
        DiskEncryptionStatusSqladminV1beta4.fromMap,
      ),
      endTime: pulumi.decodeOptionalInput(map['endTime'], pulumi.decodeString),
      enqueuedTime: pulumi.decodeOptionalInput(
        map['enqueuedTime'],
        pulumi.decodeString,
      ),
      error: pulumi.decodeOptionalObjectInput(
        map['error'],
        OperationErrorSqladminV1beta4.fromMap,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      instance: pulumi.decodeInput(map['instance'], pulumi.decodeString),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      selfLink: pulumi.decodeOptionalInput(
        map['selfLink'],
        pulumi.decodeString,
      ),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
      timeZone: pulumi.decodeOptionalInput(
        map['timeZone'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeEnumOptionalInput(
        map['type'],
        BackupRunTypeSqladminV1beta4.fromValue,
      ),
      windowStartTime: pulumi.decodeOptionalInput(
        map['windowStartTime'],
        pulumi.decodeString,
      ),
    );
  }
}
