// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_automated_backup_config.dart';
import 'get_cluster_cross_cluster_replication_config.dart';
import 'get_cluster_discovery_endpoint.dart';
import 'get_cluster_gcs_source.dart';
import 'get_cluster_maintenance_policy.dart';
import 'get_cluster_maintenance_schedule.dart';
import 'get_cluster_managed_backup_source.dart';
import 'get_cluster_managed_server_ca.dart';
import 'get_cluster_persistence_config.dart';
import 'get_cluster_psc_config.dart';
import 'get_cluster_psc_connection.dart';
import 'get_cluster_psc_service_attachment.dart';
import 'get_cluster_state_info.dart';
import 'get_cluster_zone_distribution_config.dart';

/// Result data returned by getCluster.
class const GetClusterResult({
  final String? aclPolicy,
  final String? authorizationMode,
  final List<GetClusterAutomatedBackupConfig>? automatedBackupConfigs,
  final List<String>? availableMaintenanceVersions,
  final String? backupCollection,
  final String? createTime,
  final List<GetClusterCrossClusterReplicationConfig>?
  crossClusterReplicationConfigs,
  final String? deletionPolicy,
  final bool? deletionProtectionEnabled,
  final List<GetClusterDiscoveryEndpoint>? discoveryEndpoints,
  final Map<String, String>? effectiveLabels,
  final String? effectiveMaintenanceVersion,
  final List<GetClusterGcsSource>? gcsSources,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final bool? isAclPolicyInSync,
  final String? kmsKey,
  final Map<String, String>? labels,
  final List<GetClusterMaintenancePolicy>? maintenancePolicies,
  final List<GetClusterMaintenanceSchedule>? maintenanceSchedules,
  final String? maintenanceVersion,
  final List<GetClusterManagedBackupSource>? managedBackupSources,
  final List<GetClusterManagedServerCa>? managedServerCas,
  final String? name,
  final String? nodeType,
  final List<GetClusterPersistenceConfig>? persistenceConfigs,
  final double? preciseSizeGb,
  final String? project,
  final List<GetClusterPscConfig>? pscConfigs,
  final List<GetClusterPscConnection>? pscConnections,
  final List<GetClusterPscServiceAttachment>? pscServiceAttachments,
  final Map<String, String>? pulumiLabels,
  final Map<String, String>? redisConfigs,
  final String? region,
  final int? replicaCount,
  final String? serverCaMode,
  final String? serverCaPool,
  final int? shardCount,
  final int? sizeGb,
  final String? state,
  final List<GetClusterStateInfo>? stateInfos,
  final String? transitEncryptionMode,
  final String? uid,
  final List<GetClusterZoneDistributionConfig>? zoneDistributionConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aclPolicy': ?aclPolicy,
      'authorizationMode': ?authorizationMode,
      'automatedBackupConfigs': ?switch (automatedBackupConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterAutomatedBackupConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'availableMaintenanceVersions': ?availableMaintenanceVersions,
      'backupCollection': ?backupCollection,
      'createTime': ?createTime,
      'crossClusterReplicationConfigs':
          ?switch (crossClusterReplicationConfigs) {
            null => null,
            final guardedValue =>
              pulumi.Input.encodeList<
                GetClusterCrossClusterReplicationConfig,
                Map<String, dynamic>
              >(guardedValue, (value) => value.toMap()),
          },
      'deletionPolicy': ?deletionPolicy,
      'deletionProtectionEnabled': ?deletionProtectionEnabled,
      'discoveryEndpoints': ?switch (discoveryEndpoints) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterDiscoveryEndpoint,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'effectiveLabels': ?effectiveLabels,
      'effectiveMaintenanceVersion': ?effectiveMaintenanceVersion,
      'gcsSources': ?switch (gcsSources) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetClusterGcsSource, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'isAclPolicyInSync': ?isAclPolicyInSync,
      'kmsKey': ?kmsKey,
      'labels': ?labels,
      'maintenancePolicies': ?switch (maintenancePolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterMaintenancePolicy,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'maintenanceSchedules': ?switch (maintenanceSchedules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterMaintenanceSchedule,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'maintenanceVersion': ?maintenanceVersion,
      'managedBackupSources': ?switch (managedBackupSources) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterManagedBackupSource,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'managedServerCas': ?switch (managedServerCas) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterManagedServerCa,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'nodeType': ?nodeType,
      'persistenceConfigs': ?switch (persistenceConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterPersistenceConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'preciseSizeGb': ?preciseSizeGb,
      'project': ?project,
      'pscConfigs': ?switch (pscConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetClusterPscConfig, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'pscConnections': ?switch (pscConnections) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterPscConnection,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'pscServiceAttachments': ?switch (pscServiceAttachments) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterPscServiceAttachment,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'pulumiLabels': ?pulumiLabels,
      'redisConfigs': ?redisConfigs,
      'region': ?region,
      'replicaCount': ?replicaCount,
      'serverCaMode': ?serverCaMode,
      'serverCaPool': ?serverCaPool,
      'shardCount': ?shardCount,
      'sizeGb': ?sizeGb,
      'state': ?state,
      'stateInfos': ?switch (stateInfos) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetClusterStateInfo, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'transitEncryptionMode': ?transitEncryptionMode,
      'uid': ?uid,
      'zoneDistributionConfigs': ?switch (zoneDistributionConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterZoneDistributionConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aclPolicy: pulumi.decodeOptional(map['aclPolicy'], pulumi.decodeString),
      authorizationMode: pulumi.decodeOptional(
        map['authorizationMode'],
        pulumi.decodeString,
      ),
      automatedBackupConfigs: pulumi.decodeOptional(
        map['automatedBackupConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterAutomatedBackupConfig.fromMap,
        ),
      ),
      availableMaintenanceVersions: pulumi.decodeOptional(
        map['availableMaintenanceVersions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      backupCollection: pulumi.decodeOptional(
        map['backupCollection'],
        pulumi.decodeString,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      crossClusterReplicationConfigs: pulumi.decodeOptional(
        map['crossClusterReplicationConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterCrossClusterReplicationConfig.fromMap,
        ),
      ),
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      deletionProtectionEnabled: pulumi.decodeOptional(
        map['deletionProtectionEnabled'],
        pulumi.decodeBool,
      ),
      discoveryEndpoints: pulumi.decodeOptional(
        map['discoveryEndpoints'],
        (value) =>
            pulumi.decodeObjectList(value, GetClusterDiscoveryEndpoint.fromMap),
      ),
      effectiveLabels: pulumi.decodeOptional(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      effectiveMaintenanceVersion: pulumi.decodeOptional(
        map['effectiveMaintenanceVersion'],
        pulumi.decodeString,
      ),
      gcsSources: pulumi.decodeOptional(
        map['gcsSources'],
        (value) => pulumi.decodeObjectList(value, GetClusterGcsSource.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      isAclPolicyInSync: pulumi.decodeOptional(
        map['isAclPolicyInSync'],
        pulumi.decodeBool,
      ),
      kmsKey: pulumi.decodeOptional(map['kmsKey'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      maintenancePolicies: pulumi.decodeOptional(
        map['maintenancePolicies'],
        (value) =>
            pulumi.decodeObjectList(value, GetClusterMaintenancePolicy.fromMap),
      ),
      maintenanceSchedules: pulumi.decodeOptional(
        map['maintenanceSchedules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterMaintenanceSchedule.fromMap,
        ),
      ),
      maintenanceVersion: pulumi.decodeOptional(
        map['maintenanceVersion'],
        pulumi.decodeString,
      ),
      managedBackupSources: pulumi.decodeOptional(
        map['managedBackupSources'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterManagedBackupSource.fromMap,
        ),
      ),
      managedServerCas: pulumi.decodeOptional(
        map['managedServerCas'],
        (value) =>
            pulumi.decodeObjectList(value, GetClusterManagedServerCa.fromMap),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      nodeType: pulumi.decodeOptional(map['nodeType'], pulumi.decodeString),
      persistenceConfigs: pulumi.decodeOptional(
        map['persistenceConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, GetClusterPersistenceConfig.fromMap),
      ),
      preciseSizeGb: pulumi.decodeOptional(
        map['preciseSizeGb'],
        pulumi.decodeNumber,
      ),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      pscConfigs: pulumi.decodeOptional(
        map['pscConfigs'],
        (value) => pulumi.decodeObjectList(value, GetClusterPscConfig.fromMap),
      ),
      pscConnections: pulumi.decodeOptional(
        map['pscConnections'],
        (value) =>
            pulumi.decodeObjectList(value, GetClusterPscConnection.fromMap),
      ),
      pscServiceAttachments: pulumi.decodeOptional(
        map['pscServiceAttachments'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterPscServiceAttachment.fromMap,
        ),
      ),
      pulumiLabels: pulumi.decodeOptional(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      redisConfigs: pulumi.decodeOptional(
        map['redisConfigs'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      replicaCount: pulumi.decodeOptional(
        map['replicaCount'],
        pulumi.decodeInt,
      ),
      serverCaMode: pulumi.decodeOptional(
        map['serverCaMode'],
        pulumi.decodeString,
      ),
      serverCaPool: pulumi.decodeOptional(
        map['serverCaPool'],
        pulumi.decodeString,
      ),
      shardCount: pulumi.decodeOptional(map['shardCount'], pulumi.decodeInt),
      sizeGb: pulumi.decodeOptional(map['sizeGb'], pulumi.decodeInt),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      stateInfos: pulumi.decodeOptional(
        map['stateInfos'],
        (value) => pulumi.decodeObjectList(value, GetClusterStateInfo.fromMap),
      ),
      transitEncryptionMode: pulumi.decodeOptional(
        map['transitEncryptionMode'],
        pulumi.decodeString,
      ),
      uid: pulumi.decodeOptional(map['uid'], pulumi.decodeString),
      zoneDistributionConfigs: pulumi.decodeOptional(
        map['zoneDistributionConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterZoneDistributionConfig.fromMap,
        ),
      ),
    );
  }
}
