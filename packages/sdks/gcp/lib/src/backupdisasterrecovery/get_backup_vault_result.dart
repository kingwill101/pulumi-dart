// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_backup_vault_encryption_config.dart';

/// Result data returned by getBackupVault.
class const GetBackupVaultResult({
  final String? accessRestriction,
  final bool? allowMissing,
  final Map<String, String>? annotations,
  final String? backupCount,
  final String? backupMinimumEnforcedRetentionDuration,
  final String? backupRetentionInheritance,
  final String? backupVaultId,
  final String? createTime,
  final bool? deletable,
  final String? deletionPolicy,
  final String? description,
  final Map<String, String>? effectiveAnnotations,
  final Map<String, String>? effectiveLabels,
  final String? effectiveTime,
  final List<GetBackupVaultEncryptionConfig>? encryptionConfigs,
  final String? etag,
  final bool? forceDelete,
  final bool? forceUpdate,
  final bool? forceUpdateAccessRestriction,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final bool? ignoreBackupPlanReferences,
  final bool? ignoreInactiveDatasources,
  final Map<String, String>? labels,
  final String? location,
  final String? name,
  final String? project,
  final Map<String, String>? pulumiLabels,
  final String? serviceAccount,
  final String? state,
  final String? totalStoredBytes,
  final String? uid,
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessRestriction': ?accessRestriction,
      'allowMissing': ?allowMissing,
      'annotations': ?annotations,
      'backupCount': ?backupCount,
      'backupMinimumEnforcedRetentionDuration':
          ?backupMinimumEnforcedRetentionDuration,
      'backupRetentionInheritance': ?backupRetentionInheritance,
      'backupVaultId': ?backupVaultId,
      'createTime': ?createTime,
      'deletable': ?deletable,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'effectiveAnnotations': ?effectiveAnnotations,
      'effectiveLabels': ?effectiveLabels,
      'effectiveTime': ?effectiveTime,
      'encryptionConfigs': ?switch (encryptionConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetBackupVaultEncryptionConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'etag': ?etag,
      'forceDelete': ?forceDelete,
      'forceUpdate': ?forceUpdate,
      'forceUpdateAccessRestriction': ?forceUpdateAccessRestriction,
      'id': ?id,
      'ignoreBackupPlanReferences': ?ignoreBackupPlanReferences,
      'ignoreInactiveDatasources': ?ignoreInactiveDatasources,
      'labels': ?labels,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'pulumiLabels': ?pulumiLabels,
      'serviceAccount': ?serviceAccount,
      'state': ?state,
      'totalStoredBytes': ?totalStoredBytes,
      'uid': ?uid,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessRestriction: pulumi.decodeOptional(
        map['accessRestriction'],
        pulumi.decodeString,
      ),
      allowMissing: pulumi.decodeOptional(
        map['allowMissing'],
        pulumi.decodeBool,
      ),
      annotations: pulumi.decodeOptional(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      backupCount: pulumi.decodeOptional(
        map['backupCount'],
        pulumi.decodeString,
      ),
      backupMinimumEnforcedRetentionDuration: pulumi.decodeOptional(
        map['backupMinimumEnforcedRetentionDuration'],
        pulumi.decodeString,
      ),
      backupRetentionInheritance: pulumi.decodeOptional(
        map['backupRetentionInheritance'],
        pulumi.decodeString,
      ),
      backupVaultId: pulumi.decodeOptional(
        map['backupVaultId'],
        pulumi.decodeString,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      deletable: pulumi.decodeOptional(map['deletable'], pulumi.decodeBool),
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      effectiveAnnotations: pulumi.decodeOptional(
        map['effectiveAnnotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      effectiveLabels: pulumi.decodeOptional(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      effectiveTime: pulumi.decodeOptional(
        map['effectiveTime'],
        pulumi.decodeString,
      ),
      encryptionConfigs: pulumi.decodeOptional(
        map['encryptionConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetBackupVaultEncryptionConfig.fromMap,
        ),
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      forceDelete: pulumi.decodeOptional(map['forceDelete'], pulumi.decodeBool),
      forceUpdate: pulumi.decodeOptional(map['forceUpdate'], pulumi.decodeBool),
      forceUpdateAccessRestriction: pulumi.decodeOptional(
        map['forceUpdateAccessRestriction'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ignoreBackupPlanReferences: pulumi.decodeOptional(
        map['ignoreBackupPlanReferences'],
        pulumi.decodeBool,
      ),
      ignoreInactiveDatasources: pulumi.decodeOptional(
        map['ignoreInactiveDatasources'],
        pulumi.decodeBool,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptional(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      serviceAccount: pulumi.decodeOptional(
        map['serviceAccount'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      totalStoredBytes: pulumi.decodeOptional(
        map['totalStoredBytes'],
        pulumi.decodeString,
      ),
      uid: pulumi.decodeOptional(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
