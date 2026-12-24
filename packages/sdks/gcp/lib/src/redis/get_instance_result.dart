// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_instance_maintenance_policy.dart';
import 'get_instance_maintenance_schedule.dart';
import 'get_instance_node.dart';
import 'get_instance_persistence_config.dart';
import 'get_instance_server_ca_cert.dart';

/// Result data returned by getInstance.
class const GetInstanceResult({
  final String? alternativeLocationId,
  final bool? authEnabled,
  final String? authString,
  final String? authorizedNetwork,
  final String? connectMode,
  final String? createTime,
  final String? currentLocationId,
  final String? customerManagedKey,
  final String? deletionPolicy,
  final bool? deletionProtection,
  final String? displayName,
  final Map<String, String>? effectiveLabels,
  final String? effectiveReservedIpRange,
  final String? host,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final Map<String, String>? labels,
  final String? locationId,
  final List<GetInstanceMaintenancePolicy>? maintenancePolicies,
  final List<GetInstanceMaintenanceSchedule>? maintenanceSchedules,
  final String? maintenanceVersion,
  final int? memorySizeGb,
  final String? name,
  final List<GetInstanceNode>? nodes,
  final List<GetInstancePersistenceConfig>? persistenceConfigs,
  final String? persistenceIamIdentity,
  final int? port,
  final String? project,
  final Map<String, String>? pulumiLabels,
  final String? readEndpoint,
  final int? readEndpointPort,
  final String? readReplicasMode,
  final Map<String, String>? redisConfigs,
  final String? redisVersion,
  final String? region,
  final int? replicaCount,
  final String? reservedIpRange,
  final String? secondaryIpRange,
  final List<GetInstanceServerCaCert>? serverCaCerts,
  final String? tier,
  final String? transitEncryptionMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alternativeLocationId': ?alternativeLocationId,
      'authEnabled': ?authEnabled,
      'authString': ?authString,
      'authorizedNetwork': ?authorizedNetwork,
      'connectMode': ?connectMode,
      'createTime': ?createTime,
      'currentLocationId': ?currentLocationId,
      'customerManagedKey': ?customerManagedKey,
      'deletionPolicy': ?deletionPolicy,
      'deletionProtection': ?deletionProtection,
      'displayName': ?displayName,
      'effectiveLabels': ?effectiveLabels,
      'effectiveReservedIpRange': ?effectiveReservedIpRange,
      'host': ?host,
      'id': ?id,
      'labels': ?labels,
      'locationId': ?locationId,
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
      'memorySizeGb': ?memorySizeGb,
      'name': ?name,
      'nodes': ?switch (nodes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetInstanceNode, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'persistenceConfigs': ?switch (persistenceConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstancePersistenceConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'persistenceIamIdentity': ?persistenceIamIdentity,
      'port': ?port,
      'project': ?project,
      'pulumiLabels': ?pulumiLabels,
      'readEndpoint': ?readEndpoint,
      'readEndpointPort': ?readEndpointPort,
      'readReplicasMode': ?readReplicasMode,
      'redisConfigs': ?redisConfigs,
      'redisVersion': ?redisVersion,
      'region': ?region,
      'replicaCount': ?replicaCount,
      'reservedIpRange': ?reservedIpRange,
      'secondaryIpRange': ?secondaryIpRange,
      'serverCaCerts': ?switch (serverCaCerts) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstanceServerCaCert,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'tier': ?tier,
      'transitEncryptionMode': ?transitEncryptionMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alternativeLocationId: pulumi.decodeOptional(
        map['alternativeLocationId'],
        pulumi.decodeString,
      ),
      authEnabled: pulumi.decodeOptional(map['authEnabled'], pulumi.decodeBool),
      authString: pulumi.decodeOptional(map['authString'], pulumi.decodeString),
      authorizedNetwork: pulumi.decodeOptional(
        map['authorizedNetwork'],
        pulumi.decodeString,
      ),
      connectMode: pulumi.decodeOptional(
        map['connectMode'],
        pulumi.decodeString,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      currentLocationId: pulumi.decodeOptional(
        map['currentLocationId'],
        pulumi.decodeString,
      ),
      customerManagedKey: pulumi.decodeOptional(
        map['customerManagedKey'],
        pulumi.decodeString,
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
      effectiveLabels: pulumi.decodeOptional(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      effectiveReservedIpRange: pulumi.decodeOptional(
        map['effectiveReservedIpRange'],
        pulumi.decodeString,
      ),
      host: pulumi.decodeOptional(map['host'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      locationId: pulumi.decodeOptional(map['locationId'], pulumi.decodeString),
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
      memorySizeGb: pulumi.decodeOptional(
        map['memorySizeGb'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      nodes: pulumi.decodeOptional(
        map['nodes'],
        (value) => pulumi.decodeObjectList(value, GetInstanceNode.fromMap),
      ),
      persistenceConfigs: pulumi.decodeOptional(
        map['persistenceConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstancePersistenceConfig.fromMap,
        ),
      ),
      persistenceIamIdentity: pulumi.decodeOptional(
        map['persistenceIamIdentity'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeOptional(map['port'], pulumi.decodeInt),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptional(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      readEndpoint: pulumi.decodeOptional(
        map['readEndpoint'],
        pulumi.decodeString,
      ),
      readEndpointPort: pulumi.decodeOptional(
        map['readEndpointPort'],
        pulumi.decodeInt,
      ),
      readReplicasMode: pulumi.decodeOptional(
        map['readReplicasMode'],
        pulumi.decodeString,
      ),
      redisConfigs: pulumi.decodeOptional(
        map['redisConfigs'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      redisVersion: pulumi.decodeOptional(
        map['redisVersion'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      replicaCount: pulumi.decodeOptional(
        map['replicaCount'],
        pulumi.decodeInt,
      ),
      reservedIpRange: pulumi.decodeOptional(
        map['reservedIpRange'],
        pulumi.decodeString,
      ),
      secondaryIpRange: pulumi.decodeOptional(
        map['secondaryIpRange'],
        pulumi.decodeString,
      ),
      serverCaCerts: pulumi.decodeOptional(
        map['serverCaCerts'],
        (value) =>
            pulumi.decodeObjectList(value, GetInstanceServerCaCert.fromMap),
      ),
      tier: pulumi.decodeOptional(map['tier'], pulumi.decodeString),
      transitEncryptionMode: pulumi.decodeOptional(
        map['transitEncryptionMode'],
        pulumi.decodeString,
      ),
    );
  }
}
