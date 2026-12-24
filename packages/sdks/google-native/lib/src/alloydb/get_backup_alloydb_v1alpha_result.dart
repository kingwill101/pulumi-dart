// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'encryption_config_response_alloydb_v1alpha.dart';
import 'encryption_info_response_alloydb_v1alpha.dart';
import 'quantity_based_expiry_response_alloydb_v1alpha.dart';

/// Result data returned by getBackup.
class const GetBackupAlloydbV1alphaResult({
  /// Annotations to allow client tools to store small amount of arbitrary data. This is distinct from labels. https://google.aip.dev/128
  final Map<String, String>? annotations,

  /// The full resource name of the backup source cluster (e.g., projects/{project}/locations/{region}/clusters/{cluster_id}).
  final String? clusterName,

  /// The system-generated UID of the cluster which was used to create this resource.
  final String? clusterUid,

  /// Create time stamp
  final String? createTime,

  /// The database engine major version of the cluster this backup was created from. Any restored cluster created from this backup will have the same database version.
  final String? databaseVersion,

  /// Delete time stamp
  final String? deleteTime,

  /// User-provided description of the backup.
  final String? description,

  /// User-settable and human-readable display name for the Backup.
  final String? displayName,

  /// Optional. The encryption config can be specified to encrypt the backup with a customer-managed encryption key (CMEK). When this field is not specified, the backup will then use default encryption scheme to protect the user data.
  final EncryptionConfigResponseAlloydbV1alpha? encryptionConfig,

  /// The encryption information for the backup.
  final EncryptionInfoResponseAlloydbV1alpha? encryptionInfo,

  /// For Resource freshness validation (https://google.aip.dev/154)
  final String? etag,

  /// The QuantityBasedExpiry of the backup, specified by the backup's retention policy. Once the expiry quantity is over retention, the backup is eligible to be garbage collected.
  final QuantityBasedExpiryResponseAlloydbV1alpha? expiryQuantity,

  /// The time at which after the backup is eligible to be garbage collected. It is the duration specified by the backup's retention policy, added to the backup's create_time.
  final String? expiryTime,

  /// Labels as key value pairs
  final Map<String, String>? labels,

  /// The name of the backup resource with the format: * projects/{project}/locations/{region}/backups/{backup_id} where the cluster and backup ID segments should satisfy the regex expression `[a-z]([a-z0-9-]{0,61}[a-z0-9])?`, e.g. 1-63 characters of lowercase letters, numbers, and dashes, starting with a letter, and ending with a letter or number. For more details see https://google.aip.dev/122. The prefix of the backup resource name is the name of the parent resource: * projects/{project}/locations/{region}
  final String? name,

  /// Reconciling (https://google.aip.dev/128#reconciliation), if true, indicates that the service is actively updating the resource. This can happen due to user-triggered updates or system actions like failover or maintenance.
  final bool? reconciling,

  /// Reserved for future use.
  final bool? satisfiesPzs,

  /// The size of the backup in bytes.
  final String? sizeBytes,

  /// The current state of the backup.
  final String? state,

  /// The backup type, which suggests the trigger for the backup.
  final String? type,

  /// The system-generated UID of the resource. The UID is assigned when the resource is created, and it is retained until it is deleted.
  final String? uid,

  /// Update time stamp
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'clusterName': ?clusterName,
      'clusterUid': ?clusterUid,
      'createTime': ?createTime,
      'databaseVersion': ?databaseVersion,
      'deleteTime': ?deleteTime,
      'description': ?description,
      'displayName': ?displayName,
      'encryptionConfig': ?encryptionConfig?.toMap(),
      'encryptionInfo': ?encryptionInfo?.toMap(),
      'etag': ?etag,
      'expiryQuantity': ?expiryQuantity?.toMap(),
      'expiryTime': ?expiryTime,
      'labels': ?labels,
      'name': ?name,
      'reconciling': ?reconciling,
      'satisfiesPzs': ?satisfiesPzs,
      'sizeBytes': ?sizeBytes,
      'state': ?state,
      'type': ?type,
      'uid': ?uid,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptional(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      clusterName: pulumi.decodeOptional(
        map['clusterName'],
        pulumi.decodeString,
      ),
      clusterUid: pulumi.decodeOptional(map['clusterUid'], pulumi.decodeString),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      databaseVersion: pulumi.decodeOptional(
        map['databaseVersion'],
        pulumi.decodeString,
      ),
      deleteTime: pulumi.decodeOptional(map['deleteTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      encryptionConfig: pulumi.decodeNullableObject(
        map['encryptionConfig'],
        EncryptionConfigResponseAlloydbV1alpha.fromMap,
      ),
      encryptionInfo: pulumi.decodeNullableObject(
        map['encryptionInfo'],
        EncryptionInfoResponseAlloydbV1alpha.fromMap,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      expiryQuantity: pulumi.decodeNullableObject(
        map['expiryQuantity'],
        QuantityBasedExpiryResponseAlloydbV1alpha.fromMap,
      ),
      expiryTime: pulumi.decodeOptional(map['expiryTime'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      reconciling: pulumi.decodeOptional(map['reconciling'], pulumi.decodeBool),
      satisfiesPzs: pulumi.decodeOptional(
        map['satisfiesPzs'],
        pulumi.decodeBool,
      ),
      sizeBytes: pulumi.decodeOptional(map['sizeBytes'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      uid: pulumi.decodeOptional(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
