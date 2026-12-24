// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_automated_backup_policy.dart';
import 'get_cluster_backup_source.dart';
import 'get_cluster_backupdr_backup_source.dart';
import 'get_cluster_continuous_backup_config.dart';
import 'get_cluster_continuous_backup_info.dart';
import 'get_cluster_dataplex_config.dart';
import 'get_cluster_encryption_config.dart';
import 'get_cluster_encryption_info.dart';
import 'get_cluster_initial_user.dart';
import 'get_cluster_maintenance_update_policy.dart';
import 'get_cluster_migration_source.dart';
import 'get_cluster_network_config.dart';
import 'get_cluster_psc_config.dart';
import 'get_cluster_restore_backup_source.dart';
import 'get_cluster_restore_backupdr_backup_source.dart';
import 'get_cluster_restore_backupdr_pitr_source.dart';
import 'get_cluster_restore_continuous_backup_source.dart';
import 'get_cluster_secondary_config.dart';
import 'get_cluster_trial_metadata.dart';

/// Result data returned by getCluster.
class const GetClusterResult({
  final Map<String, String>? annotations,
  final List<GetClusterAutomatedBackupPolicy>? automatedBackupPolicies,
  final List<GetClusterBackupSource>? backupSources,
  final List<GetClusterBackupdrBackupSource>? backupdrBackupSources,
  final String? clusterId,
  final String? clusterType,
  final List<GetClusterContinuousBackupConfig>? continuousBackupConfigs,
  final List<GetClusterContinuousBackupInfo>? continuousBackupInfos,
  final String? databaseVersion,
  final List<GetClusterDataplexConfig>? dataplexConfigs,
  final String? deletionPolicy,
  final bool? deletionProtection,
  final String? displayName,
  final Map<String, String>? effectiveAnnotations,
  final Map<String, String>? effectiveLabels,
  final List<GetClusterEncryptionConfig>? encryptionConfigs,
  final List<GetClusterEncryptionInfo>? encryptionInfos,
  final String? etag,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final List<GetClusterInitialUser>? initialUsers,
  final Map<String, String>? labels,
  final String? location,
  final List<GetClusterMaintenanceUpdatePolicy>? maintenanceUpdatePolicies,
  final List<GetClusterMigrationSource>? migrationSources,
  final String? name,
  final List<GetClusterNetworkConfig>? networkConfigs,
  final String? project,
  final List<GetClusterPscConfig>? pscConfigs,
  final Map<String, String>? pulumiLabels,
  final bool? reconciling,
  final List<GetClusterRestoreBackupSource>? restoreBackupSources,
  final List<GetClusterRestoreBackupdrBackupSource>?
  restoreBackupdrBackupSources,
  final List<GetClusterRestoreBackupdrPitrSource>? restoreBackupdrPitrSources,
  final List<GetClusterRestoreContinuousBackupSource>?
  restoreContinuousBackupSources,
  final List<GetClusterSecondaryConfig>? secondaryConfigs,
  final bool? skipAwaitMajorVersionUpgrade,
  final String? state,
  final String? subscriptionType,
  final List<GetClusterTrialMetadata>? trialMetadatas,
  final String? uid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'automatedBackupPolicies': ?switch (automatedBackupPolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterAutomatedBackupPolicy,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'backupSources': ?switch (backupSources) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetClusterBackupSource, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'backupdrBackupSources': ?switch (backupdrBackupSources) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterBackupdrBackupSource,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'clusterId': ?clusterId,
      'clusterType': ?clusterType,
      'continuousBackupConfigs': ?switch (continuousBackupConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterContinuousBackupConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'continuousBackupInfos': ?switch (continuousBackupInfos) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterContinuousBackupInfo,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'databaseVersion': ?databaseVersion,
      'dataplexConfigs': ?switch (dataplexConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterDataplexConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'deletionPolicy': ?deletionPolicy,
      'deletionProtection': ?deletionProtection,
      'displayName': ?displayName,
      'effectiveAnnotations': ?effectiveAnnotations,
      'effectiveLabels': ?effectiveLabels,
      'encryptionConfigs': ?switch (encryptionConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterEncryptionConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'encryptionInfos': ?switch (encryptionInfos) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterEncryptionInfo,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'etag': ?etag,
      'id': ?id,
      'initialUsers': ?switch (initialUsers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetClusterInitialUser, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'labels': ?labels,
      'location': ?location,
      'maintenanceUpdatePolicies': ?switch (maintenanceUpdatePolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterMaintenanceUpdatePolicy,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'migrationSources': ?switch (migrationSources) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterMigrationSource,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'networkConfigs': ?switch (networkConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterNetworkConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'project': ?project,
      'pscConfigs': ?switch (pscConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetClusterPscConfig, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'pulumiLabels': ?pulumiLabels,
      'reconciling': ?reconciling,
      'restoreBackupSources': ?switch (restoreBackupSources) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterRestoreBackupSource,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'restoreBackupdrBackupSources': ?switch (restoreBackupdrBackupSources) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterRestoreBackupdrBackupSource,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'restoreBackupdrPitrSources': ?switch (restoreBackupdrPitrSources) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterRestoreBackupdrPitrSource,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'restoreContinuousBackupSources':
          ?switch (restoreContinuousBackupSources) {
            null => null,
            final guardedValue =>
              pulumi.Input.encodeList<
                GetClusterRestoreContinuousBackupSource,
                Map<String, dynamic>
              >(guardedValue, (value) => value.toMap()),
          },
      'secondaryConfigs': ?switch (secondaryConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterSecondaryConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'skipAwaitMajorVersionUpgrade': ?skipAwaitMajorVersionUpgrade,
      'state': ?state,
      'subscriptionType': ?subscriptionType,
      'trialMetadatas': ?switch (trialMetadatas) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterTrialMetadata,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'uid': ?uid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptional(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      automatedBackupPolicies: pulumi.decodeOptional(
        map['automatedBackupPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterAutomatedBackupPolicy.fromMap,
        ),
      ),
      backupSources: pulumi.decodeOptional(
        map['backupSources'],
        (value) =>
            pulumi.decodeObjectList(value, GetClusterBackupSource.fromMap),
      ),
      backupdrBackupSources: pulumi.decodeOptional(
        map['backupdrBackupSources'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterBackupdrBackupSource.fromMap,
        ),
      ),
      clusterId: pulumi.decodeOptional(map['clusterId'], pulumi.decodeString),
      clusterType: pulumi.decodeOptional(
        map['clusterType'],
        pulumi.decodeString,
      ),
      continuousBackupConfigs: pulumi.decodeOptional(
        map['continuousBackupConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterContinuousBackupConfig.fromMap,
        ),
      ),
      continuousBackupInfos: pulumi.decodeOptional(
        map['continuousBackupInfos'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterContinuousBackupInfo.fromMap,
        ),
      ),
      databaseVersion: pulumi.decodeOptional(
        map['databaseVersion'],
        pulumi.decodeString,
      ),
      dataplexConfigs: pulumi.decodeOptional(
        map['dataplexConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, GetClusterDataplexConfig.fromMap),
      ),
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      deletionProtection: pulumi.decodeOptional(
        map['deletionProtection'],
        pulumi.decodeBool,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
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
      encryptionConfigs: pulumi.decodeOptional(
        map['encryptionConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, GetClusterEncryptionConfig.fromMap),
      ),
      encryptionInfos: pulumi.decodeOptional(
        map['encryptionInfos'],
        (value) =>
            pulumi.decodeObjectList(value, GetClusterEncryptionInfo.fromMap),
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      initialUsers: pulumi.decodeOptional(
        map['initialUsers'],
        (value) =>
            pulumi.decodeObjectList(value, GetClusterInitialUser.fromMap),
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      maintenanceUpdatePolicies: pulumi.decodeOptional(
        map['maintenanceUpdatePolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterMaintenanceUpdatePolicy.fromMap,
        ),
      ),
      migrationSources: pulumi.decodeOptional(
        map['migrationSources'],
        (value) =>
            pulumi.decodeObjectList(value, GetClusterMigrationSource.fromMap),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkConfigs: pulumi.decodeOptional(
        map['networkConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, GetClusterNetworkConfig.fromMap),
      ),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      pscConfigs: pulumi.decodeOptional(
        map['pscConfigs'],
        (value) => pulumi.decodeObjectList(value, GetClusterPscConfig.fromMap),
      ),
      pulumiLabels: pulumi.decodeOptional(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      reconciling: pulumi.decodeOptional(map['reconciling'], pulumi.decodeBool),
      restoreBackupSources: pulumi.decodeOptional(
        map['restoreBackupSources'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterRestoreBackupSource.fromMap,
        ),
      ),
      restoreBackupdrBackupSources: pulumi.decodeOptional(
        map['restoreBackupdrBackupSources'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterRestoreBackupdrBackupSource.fromMap,
        ),
      ),
      restoreBackupdrPitrSources: pulumi.decodeOptional(
        map['restoreBackupdrPitrSources'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterRestoreBackupdrPitrSource.fromMap,
        ),
      ),
      restoreContinuousBackupSources: pulumi.decodeOptional(
        map['restoreContinuousBackupSources'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterRestoreContinuousBackupSource.fromMap,
        ),
      ),
      secondaryConfigs: pulumi.decodeOptional(
        map['secondaryConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, GetClusterSecondaryConfig.fromMap),
      ),
      skipAwaitMajorVersionUpgrade: pulumi.decodeOptional(
        map['skipAwaitMajorVersionUpgrade'],
        pulumi.decodeBool,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      subscriptionType: pulumi.decodeOptional(
        map['subscriptionType'],
        pulumi.decodeString,
      ),
      trialMetadatas: pulumi.decodeOptional(
        map['trialMetadatas'],
        (value) =>
            pulumi.decodeObjectList(value, GetClusterTrialMetadata.fromMap),
      ),
      uid: pulumi.decodeOptional(map['uid'], pulumi.decodeString),
    );
  }
}
