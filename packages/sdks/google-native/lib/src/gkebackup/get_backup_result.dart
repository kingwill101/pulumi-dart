// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_metadata_response.dart';
import 'encryption_key_response.dart';
import 'namespaced_names_response.dart';
import 'namespaces_response.dart';

/// Result data returned by getBackup.
class const GetBackupResult({
  /// If True, all namespaces were included in the Backup.
  final bool? allNamespaces,

  /// Information about the GKE cluster from which this Backup was created.
  final ClusterMetadataResponse? clusterMetadata,

  /// Completion time of the Backup
  final String? completeTime,

  /// The size of the config backup in bytes.
  final String? configBackupSizeBytes,

  /// Whether or not the Backup contains Kubernetes Secrets. Controlled by the parent BackupPlan's include_secrets value.
  final bool? containsSecrets,

  /// Whether or not the Backup contains volume data. Controlled by the parent BackupPlan's include_volume_data value.
  final bool? containsVolumeData,

  /// The timestamp when this Backup resource was created.
  final String? createTime,

  /// Optional. Minimum age for this Backup (in days). If this field is set to a non-zero value, the Backup will be "locked" against deletion (either manual or automatic deletion) for the number of days provided (measured from the creation time of the Backup). MUST be an integer value between 0-90 (inclusive). Defaults to parent BackupPlan's backup_delete_lock_days setting and may only be increased (either at creation time or in a subsequent update).
  final int? deleteLockDays,

  /// The time at which an existing delete lock will expire for this backup (calculated from create_time + delete_lock_days).
  final String? deleteLockExpireTime,

  /// Optional. User specified descriptive string for this Backup.
  final String? description,

  /// The customer managed encryption key that was used to encrypt the Backup's artifacts. Inherited from the parent BackupPlan's encryption_key value.
  final EncryptionKeyResponse? encryptionKey,

  /// `etag` is used for optimistic concurrency control as a way to help prevent simultaneous updates of a backup from overwriting each other. It is strongly suggested that systems make use of the `etag` in the read-modify-write cycle to perform backup updates in order to avoid race conditions: An `etag` is returned in the response to `GetBackup`, and systems are expected to put that etag in the request to `UpdateBackup` or `DeleteBackup` to ensure that their change will be applied to the same version of the resource.
  final String? etag,

  /// Optional. A set of custom labels supplied by user.
  final Map<String, String>? labels,

  /// This flag indicates whether this Backup resource was created manually by a user or via a schedule in the BackupPlan. A value of True means that the Backup was created manually.
  final bool? manual,

  /// The fully qualified name of the Backup. `projects/*/locations/*/backupPlans/*/backups/*`
  final String? name,

  /// The total number of Kubernetes Pods contained in the Backup.
  final int? podCount,

  /// The total number of Kubernetes resources included in the Backup.
  final int? resourceCount,

  /// Optional. The age (in days) after which this Backup will be automatically deleted. Must be an integer value &gt;= 0: - If 0, no automatic deletion will occur for this Backup. - If not 0, this must be &gt;= delete_lock_days and &lt;= 365. Once a Backup is created, this value may only be increased. Defaults to the parent BackupPlan's backup_retain_days value.
  final int? retainDays,

  /// The time at which this Backup will be automatically deleted (calculated from create_time + retain_days).
  final String? retainExpireTime,

  /// If set, the list of ProtectedApplications whose resources were included in the Backup.
  final NamespacedNamesResponse? selectedApplications,

  /// If set, the list of namespaces that were included in the Backup.
  final NamespacesResponse? selectedNamespaces,

  /// The total size of the Backup in bytes = config backup size + sum(volume backup sizes)
  final String? sizeBytes,

  /// Current state of the Backup
  final String? state,

  /// Human-readable description of why the backup is in the current `state`.
  final String? stateReason,

  /// Server generated global unique identifier of [UUID4](https://en.wikipedia.org/wiki/Universally_unique_identifier)
  final String? uid,

  /// The timestamp when this Backup resource was last updated.
  final String? updateTime,

  /// The total number of volume backups contained in the Backup.
  final int? volumeCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allNamespaces': ?allNamespaces,
      'clusterMetadata': ?clusterMetadata?.toMap(),
      'completeTime': ?completeTime,
      'configBackupSizeBytes': ?configBackupSizeBytes,
      'containsSecrets': ?containsSecrets,
      'containsVolumeData': ?containsVolumeData,
      'createTime': ?createTime,
      'deleteLockDays': ?deleteLockDays,
      'deleteLockExpireTime': ?deleteLockExpireTime,
      'description': ?description,
      'encryptionKey': ?encryptionKey?.toMap(),
      'etag': ?etag,
      'labels': ?labels,
      'manual': ?manual,
      'name': ?name,
      'podCount': ?podCount,
      'resourceCount': ?resourceCount,
      'retainDays': ?retainDays,
      'retainExpireTime': ?retainExpireTime,
      'selectedApplications': ?selectedApplications?.toMap(),
      'selectedNamespaces': ?selectedNamespaces?.toMap(),
      'sizeBytes': ?sizeBytes,
      'state': ?state,
      'stateReason': ?stateReason,
      'uid': ?uid,
      'updateTime': ?updateTime,
      'volumeCount': ?volumeCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allNamespaces: pulumi.decodeOptional(
        map['allNamespaces'],
        pulumi.decodeBool,
      ),
      clusterMetadata: pulumi.decodeNullableObject(
        map['clusterMetadata'],
        ClusterMetadataResponse.fromMap,
      ),
      completeTime: pulumi.decodeOptional(
        map['completeTime'],
        pulumi.decodeString,
      ),
      configBackupSizeBytes: pulumi.decodeOptional(
        map['configBackupSizeBytes'],
        pulumi.decodeString,
      ),
      containsSecrets: pulumi.decodeOptional(
        map['containsSecrets'],
        pulumi.decodeBool,
      ),
      containsVolumeData: pulumi.decodeOptional(
        map['containsVolumeData'],
        pulumi.decodeBool,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      deleteLockDays: pulumi.decodeOptional(
        map['deleteLockDays'],
        pulumi.decodeInt,
      ),
      deleteLockExpireTime: pulumi.decodeOptional(
        map['deleteLockExpireTime'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      encryptionKey: pulumi.decodeNullableObject(
        map['encryptionKey'],
        EncryptionKeyResponse.fromMap,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      manual: pulumi.decodeOptional(map['manual'], pulumi.decodeBool),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      podCount: pulumi.decodeOptional(map['podCount'], pulumi.decodeInt),
      resourceCount: pulumi.decodeOptional(
        map['resourceCount'],
        pulumi.decodeInt,
      ),
      retainDays: pulumi.decodeOptional(map['retainDays'], pulumi.decodeInt),
      retainExpireTime: pulumi.decodeOptional(
        map['retainExpireTime'],
        pulumi.decodeString,
      ),
      selectedApplications: pulumi.decodeNullableObject(
        map['selectedApplications'],
        NamespacedNamesResponse.fromMap,
      ),
      selectedNamespaces: pulumi.decodeNullableObject(
        map['selectedNamespaces'],
        NamespacesResponse.fromMap,
      ),
      sizeBytes: pulumi.decodeOptional(map['sizeBytes'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      stateReason: pulumi.decodeOptional(
        map['stateReason'],
        pulumi.decodeString,
      ),
      uid: pulumi.decodeOptional(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
      volumeCount: pulumi.decodeOptional(map['volumeCount'], pulumi.decodeInt),
    );
  }
}
