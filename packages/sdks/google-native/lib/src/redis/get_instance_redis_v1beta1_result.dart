// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'maintenance_policy_response_redis_v1beta1.dart';
import 'maintenance_schedule_response_redis_v1beta1.dart';
import 'node_info_response_redis_v1beta1.dart';
import 'persistence_config_response_redis_v1beta1.dart';
import 'tls_certificate_response_redis_v1beta1.dart';

/// Result data returned by getInstance.
class const GetInstanceRedisV1beta1Result({
  /// Optional. If specified, at least one node will be provisioned in this zone in addition to the zone specified in location_id. Only applicable to standard tier. If provided, it must be a different zone from the one provided in [location_id]. Additional nodes beyond the first 2 will be placed in zones selected by the service.
  final String? alternativeLocationId,

  /// Optional. Indicates whether OSS Redis AUTH is enabled for the instance. If set to "true" AUTH is enabled on the instance. Default value is "false" meaning AUTH is disabled.
  final bool? authEnabled,

  /// Optional. The full name of the Google Compute Engine [network](https://cloud.google.com/vpc/docs/vpc) to which the instance is connected. If left unspecified, the `default` network will be used.
  final String? authorizedNetwork,

  /// Optional. The available maintenance versions that an instance could update to.
  final List<String>? availableMaintenanceVersions,

  /// Optional. The network connect mode of the Redis instance. If not provided, the connect mode defaults to DIRECT_PEERING.
  final String? connectMode,

  /// The time the instance was created.
  final String? createTime,

  /// The current zone where the Redis primary node is located. In basic tier, this will always be the same as [location_id]. In standard tier, this can be the zone of any node in the instance.
  final String? currentLocationId,

  /// Optional. The KMS key reference that the customer provides when trying to create the instance.
  final String? customerManagedKey,

  /// An arbitrary and optional user-provided name for the instance.
  final String? displayName,

  /// Hostname or IP address of the exposed Redis endpoint used by clients to connect to the service.
  final String? host,

  /// Resource labels to represent user provided metadata
  final Map<String, String>? labels,

  /// Optional. The zone where the instance will be provisioned. If not provided, the service will choose a zone from the specified region for the instance. For standard tier, additional nodes will be added across multiple zones for protection against zonal failures. If specified, at least one node will be provisioned in this zone.
  final String? location,

  /// Optional. The maintenance policy for the instance. If not provided, maintenance events can be performed at any time.
  final MaintenancePolicyResponseRedisV1beta1? maintenancePolicy,

  /// Date and time of upcoming maintenance events which have been scheduled.
  final MaintenanceScheduleResponseRedisV1beta1? maintenanceSchedule,

  /// Optional. The self service update maintenance version. The version is date based such as "20210712_00_00".
  final String? maintenanceVersion,

  /// Redis memory size in GiB.
  final int? memorySizeGb,

  /// Unique name of the resource in this scope including project and location using the form: `projects/{project_id}/locations/{location_id}/instances/{instance_id}` Note: Redis instances are managed and addressed at regional level so location_id here refers to a GCP region; however, users may choose which specific zone (or collection of zones for cross-zone instances) an instance should be provisioned in. Refer to location_id and alternative_location_id fields for more details.
  final String? name,

  /// Info per node.
  final List<NodeInfoResponseRedisV1beta1>? nodes,

  /// Optional. Persistence configuration parameters
  final PersistenceConfigResponseRedisV1beta1? persistenceConfig,

  /// Cloud IAM identity used by import / export operations to transfer data to/from Cloud Storage. Format is "serviceAccount:". The value may change over time for a given instance so should be checked before each import/export operation.
  final String? persistenceIamIdentity,

  /// The port number of the exposed Redis endpoint.
  final int? port,

  /// Hostname or IP address of the exposed readonly Redis endpoint. Standard tier only. Targets all healthy replica nodes in instance. Replication is asynchronous and replica nodes will exhibit some lag behind the primary. Write requests must target 'host'.
  final String? readEndpoint,

  /// The port number of the exposed readonly redis endpoint. Standard tier only. Write requests should target 'port'.
  final int? readEndpointPort,

  /// Optional. Read replicas mode for the instance. Defaults to READ_REPLICAS_DISABLED.
  final String? readReplicasMode,

  /// Optional. Redis configuration parameters, according to http://redis.io/topics/config. Currently, the only supported parameters are: Redis version 3.2 and newer: * maxmemory-policy * notify-keyspace-events Redis version 4.0 and newer: * activedefrag * lfu-decay-time * lfu-log-factor * maxmemory-gb Redis version 5.0 and newer: * stream-node-max-bytes * stream-node-max-entries
  final Map<String, String>? redisConfigs,

  /// Optional. The version of Redis software. If not provided, latest supported version will be used. Currently, the supported values are: * `REDIS_3_2` for Redis 3.2 compatibility * `REDIS_4_0` for Redis 4.0 compatibility (default) * `REDIS_5_0` for Redis 5.0 compatibility * `REDIS_6_X` for Redis 6.x compatibility
  final String? redisVersion,

  /// Optional. The number of replica nodes. The valid range for the Standard Tier with read replicas enabled is [1-5] and defaults to 2. If read replicas are not enabled for a Standard Tier instance, the only valid value is 1 and the default is 1. The valid value for basic tier is 0 and the default is also 0.
  final int? replicaCount,

  /// Optional. For DIRECT_PEERING mode, the CIDR range of internal addresses that are reserved for this instance. Range must be unique and non-overlapping with existing subnets in an authorized network. For PRIVATE_SERVICE_ACCESS mode, the name of one allocated IP address ranges associated with this private service access connection. If not provided, the service will choose an unused /29 block, for example, 10.0.0.0/29 or 192.168.0.0/29. For READ_REPLICAS_ENABLED the default block size is /28.
  final String? reservedIpRange,

  /// Optional. Output only. Reserved for future use. Zone Separation compliance state of the instance. Field name and documentation is obfuscated according to go/zs-resource-status.
  final bool? satisfiesPzs,

  /// Optional. Additional IP range for node placement. Required when enabling read replicas on an existing instance. For DIRECT_PEERING mode value must be a CIDR range of size /28, or "auto". For PRIVATE_SERVICE_ACCESS mode value must be the name of an allocated address range associated with the private service access connection, or "auto".
  final String? secondaryIpRange,

  /// List of server CA certificates for the instance.
  final List<TlsCertificateResponseRedisV1beta1>? serverCaCerts,

  /// The current state of this instance.
  final String? state,

  /// Additional information about the current status of this instance, if available.
  final String? statusMessage,

  /// Optional. reasons that causes instance in "SUSPENDED" state.
  final List<String>? suspensionReasons,

  /// The service tier of the instance.
  final String? tier,

  /// Optional. The TLS mode of the Redis instance. If not provided, TLS is disabled for the instance.
  final String? transitEncryptionMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alternativeLocationId': ?alternativeLocationId,
      'authEnabled': ?authEnabled,
      'authorizedNetwork': ?authorizedNetwork,
      'availableMaintenanceVersions': ?availableMaintenanceVersions,
      'connectMode': ?connectMode,
      'createTime': ?createTime,
      'currentLocationId': ?currentLocationId,
      'customerManagedKey': ?customerManagedKey,
      'displayName': ?displayName,
      'host': ?host,
      'labels': ?labels,
      'location': ?location,
      'maintenancePolicy': ?maintenancePolicy?.toMap(),
      'maintenanceSchedule': ?maintenanceSchedule?.toMap(),
      'maintenanceVersion': ?maintenanceVersion,
      'memorySizeGb': ?memorySizeGb,
      'name': ?name,
      'nodes': ?switch (nodes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            NodeInfoResponseRedisV1beta1,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'persistenceConfig': ?persistenceConfig?.toMap(),
      'persistenceIamIdentity': ?persistenceIamIdentity,
      'port': ?port,
      'readEndpoint': ?readEndpoint,
      'readEndpointPort': ?readEndpointPort,
      'readReplicasMode': ?readReplicasMode,
      'redisConfigs': ?redisConfigs,
      'redisVersion': ?redisVersion,
      'replicaCount': ?replicaCount,
      'reservedIpRange': ?reservedIpRange,
      'satisfiesPzs': ?satisfiesPzs,
      'secondaryIpRange': ?secondaryIpRange,
      'serverCaCerts': ?switch (serverCaCerts) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            TlsCertificateResponseRedisV1beta1,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'state': ?state,
      'statusMessage': ?statusMessage,
      'suspensionReasons': ?suspensionReasons,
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
      authorizedNetwork: pulumi.decodeOptional(
        map['authorizedNetwork'],
        pulumi.decodeString,
      ),
      availableMaintenanceVersions: pulumi.decodeOptional(
        map['availableMaintenanceVersions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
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
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      host: pulumi.decodeOptional(map['host'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      maintenancePolicy: pulumi.decodeNullableObject(
        map['maintenancePolicy'],
        MaintenancePolicyResponseRedisV1beta1.fromMap,
      ),
      maintenanceSchedule: pulumi.decodeNullableObject(
        map['maintenanceSchedule'],
        MaintenanceScheduleResponseRedisV1beta1.fromMap,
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
        (value) => pulumi.decodeObjectList(
          value,
          NodeInfoResponseRedisV1beta1.fromMap,
        ),
      ),
      persistenceConfig: pulumi.decodeNullableObject(
        map['persistenceConfig'],
        PersistenceConfigResponseRedisV1beta1.fromMap,
      ),
      persistenceIamIdentity: pulumi.decodeOptional(
        map['persistenceIamIdentity'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeOptional(map['port'], pulumi.decodeInt),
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
      replicaCount: pulumi.decodeOptional(
        map['replicaCount'],
        pulumi.decodeInt,
      ),
      reservedIpRange: pulumi.decodeOptional(
        map['reservedIpRange'],
        pulumi.decodeString,
      ),
      satisfiesPzs: pulumi.decodeOptional(
        map['satisfiesPzs'],
        pulumi.decodeBool,
      ),
      secondaryIpRange: pulumi.decodeOptional(
        map['secondaryIpRange'],
        pulumi.decodeString,
      ),
      serverCaCerts: pulumi.decodeOptional(
        map['serverCaCerts'],
        (value) => pulumi.decodeObjectList(
          value,
          TlsCertificateResponseRedisV1beta1.fromMap,
        ),
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      statusMessage: pulumi.decodeOptional(
        map['statusMessage'],
        pulumi.decodeString,
      ),
      suspensionReasons: pulumi.decodeOptional(
        map['suspensionReasons'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tier: pulumi.decodeOptional(map['tier'], pulumi.decodeString),
      transitEncryptionMode: pulumi.decodeOptional(
        map['transitEncryptionMode'],
        pulumi.decodeString,
      ),
    );
  }
}
