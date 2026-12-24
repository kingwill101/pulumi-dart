// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_maintenance_policy.dart';
import 'instance_maintenance_schedule.dart';
import 'instance_node.dart';
import 'instance_persistence_config.dart';
import 'instance_server_ca_cert.dart';

/// Input properties used for looking up and filtering Instance resources.
class const InstanceState({
  /// Only applicable to STANDARD_HA tier which protects the instance
  /// against zonal failures by provisioning it across two zones.
  /// If provided, it must be a different zone from the one provided in
  /// [locationId].
  final pulumi.Input<String?>? alternativeLocationId,

  /// Optional. Indicates whether OSS Redis AUTH is enabled for the
  /// instance. If set to "true" AUTH is enabled on the instance.
  /// Default value is "false" meaning AUTH is disabled.
  final pulumi.Input<bool?>? authEnabled,

  /// AUTH String set on the instance. This field will only be populated if authEnabled is true.
  final pulumi.Input<String?>? authString,

  /// The full name of the Google Compute Engine network to which the
  /// instance is connected. If left unspecified, the default network
  /// will be used.
  final pulumi.Input<String?>? authorizedNetwork,

  /// The connection mode of the Redis instance.
  /// Default value is `DIRECT_PEERING`.
  /// Possible values are: `DIRECT_PEERING`, `PRIVATE_SERVICE_ACCESS`.
  final pulumi.Input<String?>? connectMode,

  /// (Output)
  /// The time when the certificate was created.
  final pulumi.Input<String?>? createTime,

  /// The current zone where the Redis endpoint is placed.
  /// For Basic Tier instances, this will always be the same as the
  /// [locationId] provided by the user at creation time. For Standard Tier
  /// instances, this can be either [locationId] or [alternativeLocationId]
  /// and can change after a failover event.
  final pulumi.Input<String?>? currentLocationId,

  /// Optional. The KMS key reference that you want to use to encrypt the data at rest for this Redis
  /// instance. If this is provided, CMEK is enabled.
  final pulumi.Input<String?>? customerManagedKey,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Whether Terraform will be prevented from destroying the instance.
  /// When a`terraform destroy` or `pulumi up` would delete the instance,
  /// the command will fail if this field is not set to false in Terraform state.
  /// When the field is set to true or unset in Terraform state, a `pulumi up`
  /// or `terraform destroy` that would delete the instance will fail.
  /// When the field is set to false, deleting the instance is allowed.
  final pulumi.Input<bool?>? deletionProtection,

  /// An arbitrary and optional user-provided name for the instance.
  final pulumi.Input<String?>? displayName,

  /// All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Pulumi, other clients and services.
  final pulumi.Input<Map<String, String>?>? effectiveLabels,

  /// The CIDR range of internal addresses that are reserved for this
  /// instance. If not provided, the service will choose an unused /29
  /// block, for example, 10.0.0.0/29 or 192.168.0.0/29. Ranges must be
  /// unique and non-overlapping with existing subnets in an authorized
  /// network.
  final pulumi.Input<String?>? effectiveReservedIpRange,

  /// Hostname or IP address of the exposed Redis endpoint used by clients
  /// to connect to the service.
  final pulumi.Input<String?>? host,

  /// Resource labels to represent user provided metadata.
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The zone where the instance will be provisioned. If not provided,
  /// the service will choose a zone for the instance. For STANDARD_HA tier,
  /// instances will be created across two zones for protection against
  /// zonal failures. If [alternativeLocationId] is also provided, it must
  /// be different from [locationId].
  final pulumi.Input<String?>? locationId,

  /// Maintenance policy for an instance.
  /// Structure is documented below.
  final pulumi.Input<InstanceMaintenancePolicy?>? maintenancePolicy,

  /// Upcoming maintenance schedule.
  /// Structure is documented below.
  final pulumi.Input<List<InstanceMaintenanceSchedule>?>? maintenanceSchedules,

  /// The self service update maintenance version.
  final pulumi.Input<String?>? maintenanceVersion,

  /// Redis memory size in GiB.
  final pulumi.Input<int?>? memorySizeGb,

  /// The ID of the instance or a fully qualified identifier for the instance.
  final pulumi.Input<String?>? name,

  /// Output only. Info per node.
  /// Structure is documented below.
  final pulumi.Input<List<InstanceNode>?>? nodes,

  /// Persistence configuration for an instance.
  /// Structure is documented below.
  final pulumi.Input<InstancePersistenceConfig?>? persistenceConfig,

  /// Output only. Cloud IAM identity used by import / export operations
  /// to transfer data to/from Cloud Storage. Format is "serviceAccount:".
  /// The value may change over time for a given instance so should be
  /// checked before each import/export operation.
  final pulumi.Input<String?>? persistenceIamIdentity,

  /// The port number of the exposed Redis endpoint.
  final pulumi.Input<int?>? port,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The combination of labels configured directly on the resource
  /// and default labels configured on the provider.
  final pulumi.Input<Map<String, String>?>? pulumiLabels,

  /// Output only. Hostname or IP address of the exposed readonly Redis endpoint. Standard tier only.
  /// Targets all healthy replica nodes in instance. Replication is asynchronous and replica nodes
  /// will exhibit some lag behind the primary. Write requests must target 'host'.
  final pulumi.Input<String?>? readEndpoint,

  /// Output only. The port number of the exposed readonly redis endpoint. Standard tier only.
  /// Write requests should target 'port'.
  final pulumi.Input<int?>? readEndpointPort,

  /// Optional. Read replica mode. Can only be specified when trying to create the instance.
  /// If not set, Memorystore Redis backend will default to READ_REPLICAS_DISABLED.
  /// - READ_REPLICAS_DISABLED: If disabled, read endpoint will not be provided and the
  /// instance cannot scale up or down the number of replicas.
  /// - READ_REPLICAS_ENABLED: If enabled, read endpoint will be provided and the instance
  /// can scale up and down the number of replicas.
  /// Possible values are: `READ_REPLICAS_DISABLED`, `READ_REPLICAS_ENABLED`.
  final pulumi.Input<String?>? readReplicasMode,

  /// Redis configuration parameters, according to http://redis.io/topics/config.
  /// Please check Memorystore documentation for the list of supported parameters:
  /// https://cloud.google.com/memorystore/docs/redis/reference/rest/v1/projects.locations.instances#Instance.FIELDS.redis_configs
  final pulumi.Input<Map<String, String>?>? redisConfigs,

  /// The version of Redis software. If not provided, latest supported
  /// version will be used. Please check the API documentation linked
  /// at the top for the latest valid values.
  final pulumi.Input<String?>? redisVersion,

  /// The name of the Redis region of the instance.
  final pulumi.Input<String?>? region,

  /// Optional. The number of replica nodes. The valid range for the Standard Tier with
  /// read replicas enabled is [1-5] and defaults to 2. If read replicas are not enabled
  /// for a Standard Tier instance, the only valid value is 1 and the default is 1.
  /// The valid value for basic tier is 0 and the default is also 0.
  final pulumi.Input<int?>? replicaCount,

  /// The CIDR range of internal addresses that are reserved for this
  /// instance. If not provided, the service will choose an unused /29
  /// block, for example, 10.0.0.0/29 or 192.168.0.0/29. Ranges must be
  /// unique and non-overlapping with existing subnets in an authorized
  /// network.
  final pulumi.Input<String?>? reservedIpRange,

  /// Optional. Additional IP range for node placement. Required when enabling read replicas on
  /// an existing instance. For DIRECT_PEERING mode value must be a CIDR range of size /28, or
  /// "auto". For PRIVATE_SERVICE_ACCESS mode value must be the name of an allocated address
  /// range associated with the private service access connection, or "auto".
  final pulumi.Input<String?>? secondaryIpRange,

  /// List of server CA certificates for the instance.
  /// Structure is documented below.
  final pulumi.Input<List<InstanceServerCaCert>?>? serverCaCerts,

  /// The service tier of the instance. Must be one of these values:
  /// - BASIC: standalone instance
  /// - STANDARD_HA: highly available primary/replica instances
  /// Default value is `BASIC`.
  /// Possible values are: `BASIC`, `STANDARD_HA`.
  final pulumi.Input<String?>? tier,

  /// The TLS mode of the Redis instance, If not provided, TLS is disabled for the instance.
  /// - SERVER_AUTHENTICATION: Client to Server traffic encryption enabled with server authentication
  /// Default value is `DISABLED`.
  /// Possible values are: `SERVER_AUTHENTICATION`, `DISABLED`.
  final pulumi.Input<String?>? transitEncryptionMode,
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
      'labels': ?labels,
      'locationId': ?locationId,
      'maintenancePolicy':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceMaintenancePolicy,
            Map<String, dynamic>
          >(maintenancePolicy, (value) => value.toMap()),
      'maintenanceSchedules':
          ?pulumi.Input.mapOptionalInputValue<
            List<InstanceMaintenanceSchedule>,
            List<Map<String, dynamic>>
          >(
            maintenanceSchedules,
            (value) =>
                pulumi.Input.encodeList<
                  InstanceMaintenanceSchedule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'maintenanceVersion': ?maintenanceVersion,
      'memorySizeGb': ?memorySizeGb,
      'name': ?name,
      'nodes':
          ?pulumi.Input.mapOptionalInputValue<
            List<InstanceNode>,
            List<Map<String, dynamic>>
          >(
            nodes,
            (value) =>
                pulumi.Input.encodeList<InstanceNode, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'persistenceConfig':
          ?pulumi.Input.mapOptionalInputValue<
            InstancePersistenceConfig,
            Map<String, dynamic>
          >(persistenceConfig, (value) => value.toMap()),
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
      'serverCaCerts':
          ?pulumi.Input.mapOptionalInputValue<
            List<InstanceServerCaCert>,
            List<Map<String, dynamic>>
          >(
            serverCaCerts,
            (value) =>
                pulumi.Input.encodeList<
                  InstanceServerCaCert,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tier': ?tier,
      'transitEncryptionMode': ?transitEncryptionMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alternativeLocationId: pulumi.decodeOptionalInput(
        map['alternativeLocationId'],
        pulumi.decodeString,
      ),
      authEnabled: pulumi.decodeOptionalInput(
        map['authEnabled'],
        pulumi.decodeBool,
      ),
      authString: pulumi.decodeOptionalInput(
        map['authString'],
        pulumi.decodeString,
      ),
      authorizedNetwork: pulumi.decodeOptionalInput(
        map['authorizedNetwork'],
        pulumi.decodeString,
      ),
      connectMode: pulumi.decodeOptionalInput(
        map['connectMode'],
        pulumi.decodeString,
      ),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      currentLocationId: pulumi.decodeOptionalInput(
        map['currentLocationId'],
        pulumi.decodeString,
      ),
      customerManagedKey: pulumi.decodeOptionalInput(
        map['customerManagedKey'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      deletionProtection: pulumi.decodeOptionalInput(
        map['deletionProtection'],
        pulumi.decodeBool,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      effectiveLabels: pulumi.decodeOptionalInput(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      effectiveReservedIpRange: pulumi.decodeOptionalInput(
        map['effectiveReservedIpRange'],
        pulumi.decodeString,
      ),
      host: pulumi.decodeOptionalInput(map['host'], pulumi.decodeString),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      locationId: pulumi.decodeOptionalInput(
        map['locationId'],
        pulumi.decodeString,
      ),
      maintenancePolicy: pulumi.decodeOptionalObjectInput(
        map['maintenancePolicy'],
        InstanceMaintenancePolicy.fromMap,
      ),
      maintenanceSchedules: pulumi.decodeOptionalInput(
        map['maintenanceSchedules'],
        (value) =>
            pulumi.decodeObjectList(value, InstanceMaintenanceSchedule.fromMap),
      ),
      maintenanceVersion: pulumi.decodeOptionalInput(
        map['maintenanceVersion'],
        pulumi.decodeString,
      ),
      memorySizeGb: pulumi.decodeOptionalInput(
        map['memorySizeGb'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      nodes: pulumi.decodeOptionalInput(
        map['nodes'],
        (value) => pulumi.decodeObjectList(value, InstanceNode.fromMap),
      ),
      persistenceConfig: pulumi.decodeOptionalObjectInput(
        map['persistenceConfig'],
        InstancePersistenceConfig.fromMap,
      ),
      persistenceIamIdentity: pulumi.decodeOptionalInput(
        map['persistenceIamIdentity'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptionalInput(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      readEndpoint: pulumi.decodeOptionalInput(
        map['readEndpoint'],
        pulumi.decodeString,
      ),
      readEndpointPort: pulumi.decodeOptionalInput(
        map['readEndpointPort'],
        pulumi.decodeInt,
      ),
      readReplicasMode: pulumi.decodeOptionalInput(
        map['readReplicasMode'],
        pulumi.decodeString,
      ),
      redisConfigs: pulumi.decodeOptionalInput(
        map['redisConfigs'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      redisVersion: pulumi.decodeOptionalInput(
        map['redisVersion'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      replicaCount: pulumi.decodeOptionalInput(
        map['replicaCount'],
        pulumi.decodeInt,
      ),
      reservedIpRange: pulumi.decodeOptionalInput(
        map['reservedIpRange'],
        pulumi.decodeString,
      ),
      secondaryIpRange: pulumi.decodeOptionalInput(
        map['secondaryIpRange'],
        pulumi.decodeString,
      ),
      serverCaCerts: pulumi.decodeOptionalInput(
        map['serverCaCerts'],
        (value) => pulumi.decodeObjectList(value, InstanceServerCaCert.fromMap),
      ),
      tier: pulumi.decodeOptionalInput(map['tier'], pulumi.decodeString),
      transitEncryptionMode: pulumi.decodeOptionalInput(
        map['transitEncryptionMode'],
        pulumi.decodeString,
      ),
    );
  }
}
