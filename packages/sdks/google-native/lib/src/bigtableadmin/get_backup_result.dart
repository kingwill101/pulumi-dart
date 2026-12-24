// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'encryption_info_response.dart';

/// Result data returned by getBackup.
class const GetBackupResult({
  /// The encryption information for the backup.
  final EncryptionInfoResponse? encryptionInfo,

  /// `end_time` is the time that the backup was finished. The row data in the backup will be no newer than this timestamp.
  final String? endTime,

  /// The expiration time of the backup, with microseconds granularity that must be at least 6 hours and at most 90 days from the time the request is received. Once the `expire_time` has passed, Cloud Bigtable will delete the backup and free the resources used by the backup.
  final String? expireTime,

  /// A globally unique identifier for the backup which cannot be changed. Values are of the form `projects/{project}/instances/{instance}/clusters/{cluster}/ backups/_a-zA-Z0-9*` The final segment of the name must be between 1 and 50 characters in length. The backup is stored in the cluster identified by the prefix of the backup name of the form `projects/{project}/instances/{instance}/clusters/{cluster}`.
  final String? name,

  /// Size of the backup in bytes.
  final String? sizeBytes,

  /// Name of the backup from which this backup was copied. If a backup is not created by copying a backup, this field will be empty. Values are of the form: projects//instances//backups/.
  final String? sourceBackup,

  /// Immutable. Name of the table from which this backup was created. This needs to be in the same instance as the backup. Values are of the form `projects/{project}/instances/{instance}/tables/{source_table}`.
  final String? sourceTable,

  /// `start_time` is the time that the backup was started (i.e. approximately the time the CreateBackup request is received). The row data in this backup will be no older than this timestamp.
  final String? startTime,

  /// The current state of the backup.
  final String? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encryptionInfo': ?encryptionInfo?.toMap(),
      'endTime': ?endTime,
      'expireTime': ?expireTime,
      'name': ?name,
      'sizeBytes': ?sizeBytes,
      'sourceBackup': ?sourceBackup,
      'sourceTable': ?sourceTable,
      'startTime': ?startTime,
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encryptionInfo: pulumi.decodeNullableObject(
        map['encryptionInfo'],
        EncryptionInfoResponse.fromMap,
      ),
      endTime: pulumi.decodeOptional(map['endTime'], pulumi.decodeString),
      expireTime: pulumi.decodeOptional(map['expireTime'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      sizeBytes: pulumi.decodeOptional(map['sizeBytes'], pulumi.decodeString),
      sourceBackup: pulumi.decodeOptional(
        map['sourceBackup'],
        pulumi.decodeString,
      ),
      sourceTable: pulumi.decodeOptional(
        map['sourceTable'],
        pulumi.decodeString,
      ),
      startTime: pulumi.decodeOptional(map['startTime'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
    );
  }
}
