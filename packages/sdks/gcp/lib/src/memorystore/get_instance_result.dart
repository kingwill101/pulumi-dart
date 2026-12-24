// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_instance_automated_backup_config.dart';
import 'get_instance_cross_instance_replication_config.dart';
import 'get_instance_desired_auto_created_endpoint.dart';
import 'get_instance_desired_psc_auto_connection.dart';
import 'get_instance_discovery_endpoint.dart';
import 'get_instance_endpoint.dart';
import 'get_instance_gcs_source.dart';
import 'get_instance_maintenance_policy.dart';
import 'get_instance_maintenance_schedule.dart';
import 'get_instance_managed_backup_source.dart';
import 'get_instance_managed_server_ca.dart';
import 'get_instance_node_config.dart';
import 'get_instance_persistence_config.dart';
import 'get_instance_psc_attachment_detail.dart';
import 'get_instance_psc_auto_connection.dart';
import 'get_instance_state_info.dart';
import 'get_instance_zone_distribution_config.dart';

/// Result data returned by getInstance.
class const GetInstanceResult({
  final String? aclPolicy,
  final String? authorizationMode,
  final List<GetInstanceAutomatedBackupConfig>? automatedBackupConfigs,
  final List<String>? availableMaintenanceVersions,
  final String? backupCollection,
  final String? createTime,
  final List<GetInstanceCrossInstanceReplicationConfig>?
  crossInstanceReplicationConfigs,
  final String? deletionPolicy,
  final bool? deletionProtectionEnabled,
  final List<GetInstanceDesiredAutoCreatedEndpoint>?
  desiredAutoCreatedEndpoints,
  final List<GetInstanceDesiredPscAutoConnection>? desiredPscAutoConnections,
  final List<GetInstanceDiscoveryEndpoint>? discoveryEndpoints,
  final Map<String, String>? effectiveLabels,
  final String? effectiveMaintenanceVersion,
  final List<GetInstanceEndpoint>? endpoints,
  final Map<String, String>? engineConfigs,
  final String? engineVersion,
  final List<GetInstanceGcsSource>? gcsSources,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? instanceId,
  final bool? isAclPolicyInSync,
  final String? kmsKey,
  final Map<String, String>? labels,
  final String? location,
  final List<GetInstanceMaintenancePolicy>? maintenancePolicies,
  final List<GetInstanceMaintenanceSchedule>? maintenanceSchedules,
  final String? maintenanceVersion,
  final List<GetInstanceManagedBackupSource>? managedBackupSources,
  final List<GetInstanceManagedServerCa>? managedServerCas,
  final String? mode,
  final String? name,
  final List<GetInstanceNodeConfig>? nodeConfigs,
  final String? nodeType,
  final List<GetInstancePersistenceConfig>? persistenceConfigs,
  final String? project,
  final List<GetInstancePscAttachmentDetail>? pscAttachmentDetails,
  final List<GetInstancePscAutoConnection>? pscAutoConnections,
  final Map<String, String>? pulumiLabels,
  final int? replicaCount,
  final String? serverCaMode,
  final String? serverCaPool,
  final int? shardCount,
  final String? state,
  final List<GetInstanceStateInfo>? stateInfos,
  final String? transitEncryptionMode,
  final String? uid,
  final String? updateTime,
  final List<GetInstanceZoneDistributionConfig>? zoneDistributionConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aclPolicy': ?aclPolicy,
      'authorizationMode': ?authorizationMode,
      'automatedBackupConfigs': ?switch (automatedBackupConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstanceAutomatedBackupConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'availableMaintenanceVersions': ?availableMaintenanceVersions,
      'backupCollection': ?backupCollection,
      'createTime': ?createTime,
      'crossInstanceReplicationConfigs':
          ?switch (crossInstanceReplicationConfigs) {
            null => null,
            final guardedValue =>
              pulumi.Input.encodeList<
                GetInstanceCrossInstanceReplicationConfig,
                Map<String, dynamic>
              >(guardedValue, (value) => value.toMap()),
          },
      'deletionPolicy': ?deletionPolicy,
      'deletionProtectionEnabled': ?deletionProtectionEnabled,
      'desiredAutoCreatedEndpoints': ?switch (desiredAutoCreatedEndpoints) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstanceDesiredAutoCreatedEndpoint,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'desiredPscAutoConnections': ?switch (desiredPscAutoConnections) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstanceDesiredPscAutoConnection,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'discoveryEndpoints': ?switch (discoveryEndpoints) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstanceDiscoveryEndpoint,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'effectiveLabels': ?effectiveLabels,
      'effectiveMaintenanceVersion': ?effectiveMaintenanceVersion,
      'endpoints': ?switch (endpoints) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetInstanceEndpoint, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'engineConfigs': ?engineConfigs,
      'engineVersion': ?engineVersion,
      'gcsSources': ?switch (gcsSources) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetInstanceGcsSource, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'instanceId': ?instanceId,
      'isAclPolicyInSync': ?isAclPolicyInSync,
      'kmsKey': ?kmsKey,
      'labels': ?labels,
      'location': ?location,
      'maintenancePolicies': ?switch (maintenancePolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstanceMaintenancePolicy,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'maintenanceSchedules': ?switch (maintenanceSchedules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstanceMaintenanceSchedule,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'maintenanceVersion': ?maintenanceVersion,
      'managedBackupSources': ?switch (managedBackupSources) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstanceManagedBackupSource,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'managedServerCas': ?switch (managedServerCas) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstanceManagedServerCa,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'mode': ?mode,
      'name': ?name,
      'nodeConfigs': ?switch (nodeConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetInstanceNodeConfig, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'nodeType': ?nodeType,
      'persistenceConfigs': ?switch (persistenceConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstancePersistenceConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'project': ?project,
      'pscAttachmentDetails': ?switch (pscAttachmentDetails) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstancePscAttachmentDetail,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'pscAutoConnections': ?switch (pscAutoConnections) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstancePscAutoConnection,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'pulumiLabels': ?pulumiLabels,
      'replicaCount': ?replicaCount,
      'serverCaMode': ?serverCaMode,
      'serverCaPool': ?serverCaPool,
      'shardCount': ?shardCount,
      'state': ?state,
      'stateInfos': ?switch (stateInfos) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetInstanceStateInfo, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'transitEncryptionMode': ?transitEncryptionMode,
      'uid': ?uid,
      'updateTime': ?updateTime,
      'zoneDistributionConfigs': ?switch (zoneDistributionConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstanceZoneDistributionConfig,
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
          GetInstanceAutomatedBackupConfig.fromMap,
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
      crossInstanceReplicationConfigs: pulumi.decodeOptional(
        map['crossInstanceReplicationConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceCrossInstanceReplicationConfig.fromMap,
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
      desiredAutoCreatedEndpoints: pulumi.decodeOptional(
        map['desiredAutoCreatedEndpoints'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceDesiredAutoCreatedEndpoint.fromMap,
        ),
      ),
      desiredPscAutoConnections: pulumi.decodeOptional(
        map['desiredPscAutoConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceDesiredPscAutoConnection.fromMap,
        ),
      ),
      discoveryEndpoints: pulumi.decodeOptional(
        map['discoveryEndpoints'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceDiscoveryEndpoint.fromMap,
        ),
      ),
      effectiveLabels: pulumi.decodeOptional(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      effectiveMaintenanceVersion: pulumi.decodeOptional(
        map['effectiveMaintenanceVersion'],
        pulumi.decodeString,
      ),
      endpoints: pulumi.decodeOptional(
        map['endpoints'],
        (value) => pulumi.decodeObjectList(value, GetInstanceEndpoint.fromMap),
      ),
      engineConfigs: pulumi.decodeOptional(
        map['engineConfigs'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      engineVersion: pulumi.decodeOptional(
        map['engineVersion'],
        pulumi.decodeString,
      ),
      gcsSources: pulumi.decodeOptional(
        map['gcsSources'],
        (value) => pulumi.decodeObjectList(value, GetInstanceGcsSource.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      instanceId: pulumi.decodeOptional(map['instanceId'], pulumi.decodeString),
      isAclPolicyInSync: pulumi.decodeOptional(
        map['isAclPolicyInSync'],
        pulumi.decodeBool,
      ),
      kmsKey: pulumi.decodeOptional(map['kmsKey'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      maintenancePolicies: pulumi.decodeOptional(
        map['maintenancePolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceMaintenancePolicy.fromMap,
        ),
      ),
      maintenanceSchedules: pulumi.decodeOptional(
        map['maintenanceSchedules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceMaintenanceSchedule.fromMap,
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
          GetInstanceManagedBackupSource.fromMap,
        ),
      ),
      managedServerCas: pulumi.decodeOptional(
        map['managedServerCas'],
        (value) =>
            pulumi.decodeObjectList(value, GetInstanceManagedServerCa.fromMap),
      ),
      mode: pulumi.decodeOptional(map['mode'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      nodeConfigs: pulumi.decodeOptional(
        map['nodeConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, GetInstanceNodeConfig.fromMap),
      ),
      nodeType: pulumi.decodeOptional(map['nodeType'], pulumi.decodeString),
      persistenceConfigs: pulumi.decodeOptional(
        map['persistenceConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstancePersistenceConfig.fromMap,
        ),
      ),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      pscAttachmentDetails: pulumi.decodeOptional(
        map['pscAttachmentDetails'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstancePscAttachmentDetail.fromMap,
        ),
      ),
      pscAutoConnections: pulumi.decodeOptional(
        map['pscAutoConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstancePscAutoConnection.fromMap,
        ),
      ),
      pulumiLabels: pulumi.decodeOptional(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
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
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      stateInfos: pulumi.decodeOptional(
        map['stateInfos'],
        (value) => pulumi.decodeObjectList(value, GetInstanceStateInfo.fromMap),
      ),
      transitEncryptionMode: pulumi.decodeOptional(
        map['transitEncryptionMode'],
        pulumi.decodeString,
      ),
      uid: pulumi.decodeOptional(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
      zoneDistributionConfigs: pulumi.decodeOptional(
        map['zoneDistributionConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceZoneDistributionConfig.fromMap,
        ),
      ),
    );
  }
}
