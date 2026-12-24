// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'disk_encryption_configuration_response_sqladmin_v1beta4.dart';
import 'disk_encryption_status_response_sqladmin_v1beta4.dart';
import 'operation_error_response_sqladmin_v1beta4.dart';

/// Result data returned by getBackupRun.
class const GetBackupRunSqladminV1beta4Result({
  /// Specifies the kind of backup, PHYSICAL or DEFAULT_SNAPSHOT.
  final String? backupKind,

  /// The description of this run, only applicable to on-demand backups.
  final String? description,

  /// Encryption configuration specific to a backup.
  final DiskEncryptionConfigurationResponseSqladminV1beta4?
  diskEncryptionConfiguration,

  /// Encryption status specific to a backup.
  final DiskEncryptionStatusResponseSqladminV1beta4? diskEncryptionStatus,

  /// The time the backup operation completed in UTC timezone in [RFC 3339](https://tools.ietf.org/html/rfc3339) format, for example `2012-11-15T16:19:00.094Z`.
  final String? endTime,

  /// The time the run was enqueued in UTC timezone in [RFC 3339](https://tools.ietf.org/html/rfc3339) format, for example `2012-11-15T16:19:00.094Z`.
  final String? enqueuedTime,

  /// Information about why the backup operation failed. This is only present if the run has the FAILED status.
  final OperationErrorResponseSqladminV1beta4? error,

  /// Name of the database instance.
  final String? instance,

  /// This is always `sql#backupRun`.
  final String? kind,

  /// Location of the backups.
  final String? location,

  /// The URI of this resource.
  final String? selfLink,

  /// The time the backup operation actually started in UTC timezone in [RFC 3339](https://tools.ietf.org/html/rfc3339) format, for example `2012-11-15T16:19:00.094Z`.
  final String? startTime,

  /// The status of this run.
  final String? status,

  /// Backup time zone to prevent restores to an instance with a different time zone. Now relevant only for SQL Server.
  final String? timeZone,

  /// The type of this run; can be either "AUTOMATED" or "ON_DEMAND" or "FINAL". This field defaults to "ON_DEMAND" and is ignored, when specified for insert requests.
  final String? type,

  /// The start time of the backup window during which this the backup was attempted in [RFC 3339](https://tools.ietf.org/html/rfc3339) format, for example `2012-11-15T16:19:00.094Z`.
  final String? windowStartTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupKind': ?backupKind,
      'description': ?description,
      'diskEncryptionConfiguration': ?diskEncryptionConfiguration?.toMap(),
      'diskEncryptionStatus': ?diskEncryptionStatus?.toMap(),
      'endTime': ?endTime,
      'enqueuedTime': ?enqueuedTime,
      'error': ?error?.toMap(),
      'instance': ?instance,
      'kind': ?kind,
      'location': ?location,
      'selfLink': ?selfLink,
      'startTime': ?startTime,
      'status': ?status,
      'timeZone': ?timeZone,
      'type': ?type,
      'windowStartTime': ?windowStartTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupKind: pulumi.decodeOptional(map['backupKind'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      diskEncryptionConfiguration: pulumi.decodeNullableObject(
        map['diskEncryptionConfiguration'],
        DiskEncryptionConfigurationResponseSqladminV1beta4.fromMap,
      ),
      diskEncryptionStatus: pulumi.decodeNullableObject(
        map['diskEncryptionStatus'],
        DiskEncryptionStatusResponseSqladminV1beta4.fromMap,
      ),
      endTime: pulumi.decodeOptional(map['endTime'], pulumi.decodeString),
      enqueuedTime: pulumi.decodeOptional(
        map['enqueuedTime'],
        pulumi.decodeString,
      ),
      error: pulumi.decodeNullableObject(
        map['error'],
        OperationErrorResponseSqladminV1beta4.fromMap,
      ),
      instance: pulumi.decodeOptional(map['instance'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
      startTime: pulumi.decodeOptional(map['startTime'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      timeZone: pulumi.decodeOptional(map['timeZone'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      windowStartTime: pulumi.decodeOptional(
        map['windowStartTime'],
        pulumi.decodeString,
      ),
    );
  }
}
