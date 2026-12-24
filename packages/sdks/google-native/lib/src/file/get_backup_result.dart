// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getBackup.
class const GetBackupResult({
  /// Capacity of the source file share when the backup was created.
  final String? capacityGb,

  /// The time when the backup was created.
  final String? createTime,

  /// A description of the backup with 2048 characters or less. Requests with longer descriptions will be rejected.
  final String? description,

  /// Amount of bytes that will be downloaded if the backup is restored. This may be different than storage bytes, since sequential backups of the same disk will share storage.
  final String? downloadBytes,

  /// Immutable. KMS key name used for data encryption.
  final String? kmsKey,

  /// Resource labels to represent user provided metadata.
  final Map<String, String>? labels,

  /// The resource name of the backup, in the format `projects/{project_number}/locations/{location_id}/backups/{backup_id}`.
  final String? name,

  /// Reserved for future use.
  final bool? satisfiesPzs,

  /// Name of the file share in the source Filestore instance that the backup is created from.
  final String? sourceFileShare,

  /// The resource name of the source Filestore instance, in the format `projects/{project_number}/locations/{location_id}/instances/{instance_id}`, used to create this backup.
  final String? sourceInstance,

  /// The service tier of the source Filestore instance that this backup is created from.
  final String? sourceInstanceTier,

  /// The backup state.
  final String? state,

  /// The size of the storage used by the backup. As backups share storage, this number is expected to change with backup creation/deletion.
  final String? storageBytes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacityGb': ?capacityGb,
      'createTime': ?createTime,
      'description': ?description,
      'downloadBytes': ?downloadBytes,
      'kmsKey': ?kmsKey,
      'labels': ?labels,
      'name': ?name,
      'satisfiesPzs': ?satisfiesPzs,
      'sourceFileShare': ?sourceFileShare,
      'sourceInstance': ?sourceInstance,
      'sourceInstanceTier': ?sourceInstanceTier,
      'state': ?state,
      'storageBytes': ?storageBytes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacityGb: pulumi.decodeOptional(map['capacityGb'], pulumi.decodeString),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      downloadBytes: pulumi.decodeOptional(
        map['downloadBytes'],
        pulumi.decodeString,
      ),
      kmsKey: pulumi.decodeOptional(map['kmsKey'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      satisfiesPzs: pulumi.decodeOptional(
        map['satisfiesPzs'],
        pulumi.decodeBool,
      ),
      sourceFileShare: pulumi.decodeOptional(
        map['sourceFileShare'],
        pulumi.decodeString,
      ),
      sourceInstance: pulumi.decodeOptional(
        map['sourceInstance'],
        pulumi.decodeString,
      ),
      sourceInstanceTier: pulumi.decodeOptional(
        map['sourceInstanceTier'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      storageBytes: pulumi.decodeOptional(
        map['storageBytes'],
        pulumi.decodeString,
      ),
    );
  }
}
