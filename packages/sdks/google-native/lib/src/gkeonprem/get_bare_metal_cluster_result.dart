// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bare_metal_cluster_operations_config_response.dart';
import 'bare_metal_cluster_upgrade_policy_response.dart';
import 'bare_metal_control_plane_config_response.dart';
import 'bare_metal_load_balancer_config_response.dart';
import 'bare_metal_maintenance_config_response.dart';
import 'bare_metal_maintenance_status_response.dart';
import 'bare_metal_network_config_response.dart';
import 'bare_metal_node_access_config_response.dart';
import 'bare_metal_os_environment_config_response.dart';
import 'bare_metal_proxy_config_response.dart';
import 'bare_metal_security_config_response.dart';
import 'bare_metal_storage_config_response.dart';
import 'bare_metal_workload_node_config_response.dart';
import 'binary_authorization_response.dart';
import 'fleet_response.dart';
import 'resource_status_response.dart';
import 'validation_check_response.dart';

/// Result data returned by getBareMetalCluster.
class const GetBareMetalClusterResult({
  /// The admin cluster this bare metal user cluster belongs to. This is the full resource name of the admin cluster's fleet membership.
  final String? adminClusterMembership,

  /// The resource name of the bare metal admin cluster managing this user cluster.
  final String? adminClusterName,

  /// Annotations on the bare metal user cluster. This field has the same restrictions as Kubernetes annotations. The total size of all keys and values combined is limited to 256k. Key can have 2 segments: prefix (optional) and name (required), separated by a slash (/). Prefix must be a DNS subdomain. Name must be 63 characters or less, begin and end with alphanumerics, with dashes (-), underscores (_), dots (.), and alphanumerics between.
  final Map<String, String>? annotations,

  /// The Anthos clusters on bare metal version for your user cluster.
  final String? bareMetalVersion,

  /// Binary Authorization related configurations.
  final BinaryAuthorizationResponse? binaryAuthorization,

  /// Cluster operations configuration.
  final BareMetalClusterOperationsConfigResponse? clusterOperations,

  /// Control plane configuration.
  final BareMetalControlPlaneConfigResponse? controlPlane,

  /// The time when the bare metal user cluster was created.
  final String? createTime,

  /// The time when the bare metal user cluster was deleted. If the resource is not deleted, this must be empty
  final String? deleteTime,

  /// A human readable description of this bare metal user cluster.
  final String? description,

  /// The IP address of the bare metal user cluster's API server.
  final String? endpoint,

  /// This checksum is computed by the server based on the value of other fields, and may be sent on update and delete requests to ensure the client has an up-to-date value before proceeding. Allows clients to perform consistent read-modify-writes through optimistic concurrency control.
  final String? etag,

  /// Fleet configuration for the cluster.
  final FleetResponse? fleet,

  /// Load balancer configuration.
  final BareMetalLoadBalancerConfigResponse? loadBalancer,

  /// The object name of the bare metal user cluster custom resource on the associated admin cluster. This field is used to support conflicting names when enrolling existing clusters to the API. When used as a part of cluster enrollment, this field will differ from the name in the resource name. For new clusters, this field will match the user provided cluster name and be visible in the last component of the resource name. It is not modifiable. When the local name and cluster name differ, the local name is used in the admin cluster controller logs. You use the cluster name when accessing the cluster using bmctl and kubectl.
  final String? localName,

  /// Maintenance configuration.
  final BareMetalMaintenanceConfigResponse? maintenanceConfig,

  /// Status of on-going maintenance tasks.
  final BareMetalMaintenanceStatusResponse? maintenanceStatus,

  /// Immutable. The bare metal user cluster resource name.
  final String? name,

  /// Network configuration.
  final BareMetalNetworkConfigResponse? networkConfig,

  /// Node access related configurations.
  final BareMetalNodeAccessConfigResponse? nodeAccessConfig,

  /// Workload node configuration.
  final BareMetalWorkloadNodeConfigResponse? nodeConfig,

  /// OS environment related configurations.
  final BareMetalOsEnvironmentConfigResponse? osEnvironmentConfig,

  /// Proxy configuration.
  final BareMetalProxyConfigResponse? proxy,

  /// If set, there are currently changes in flight to the bare metal user cluster.
  final bool? reconciling,

  /// Security related setting configuration.
  final BareMetalSecurityConfigResponse? securityConfig,

  /// The current state of the bare metal user cluster.
  final String? state,

  /// Detailed cluster status.
  final ResourceStatusResponse? status,

  /// Storage configuration.
  final BareMetalStorageConfigResponse? storage,

  /// The unique identifier of the bare metal user cluster.
  final String? uid,

  /// The time when the bare metal user cluster was last updated.
  final String? updateTime,

  /// The cluster upgrade policy.
  final BareMetalClusterUpgradePolicyResponse? upgradePolicy,

  /// The result of the preflight check.
  final ValidationCheckResponse? validationCheck,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminClusterMembership': ?adminClusterMembership,
      'adminClusterName': ?adminClusterName,
      'annotations': ?annotations,
      'bareMetalVersion': ?bareMetalVersion,
      'binaryAuthorization': ?binaryAuthorization?.toMap(),
      'clusterOperations': ?clusterOperations?.toMap(),
      'controlPlane': ?controlPlane?.toMap(),
      'createTime': ?createTime,
      'deleteTime': ?deleteTime,
      'description': ?description,
      'endpoint': ?endpoint,
      'etag': ?etag,
      'fleet': ?fleet?.toMap(),
      'loadBalancer': ?loadBalancer?.toMap(),
      'localName': ?localName,
      'maintenanceConfig': ?maintenanceConfig?.toMap(),
      'maintenanceStatus': ?maintenanceStatus?.toMap(),
      'name': ?name,
      'networkConfig': ?networkConfig?.toMap(),
      'nodeAccessConfig': ?nodeAccessConfig?.toMap(),
      'nodeConfig': ?nodeConfig?.toMap(),
      'osEnvironmentConfig': ?osEnvironmentConfig?.toMap(),
      'proxy': ?proxy?.toMap(),
      'reconciling': ?reconciling,
      'securityConfig': ?securityConfig?.toMap(),
      'state': ?state,
      'status': ?status?.toMap(),
      'storage': ?storage?.toMap(),
      'uid': ?uid,
      'updateTime': ?updateTime,
      'upgradePolicy': ?upgradePolicy?.toMap(),
      'validationCheck': ?validationCheck?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminClusterMembership: pulumi.decodeOptional(
        map['adminClusterMembership'],
        pulumi.decodeString,
      ),
      adminClusterName: pulumi.decodeOptional(
        map['adminClusterName'],
        pulumi.decodeString,
      ),
      annotations: pulumi.decodeOptional(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      bareMetalVersion: pulumi.decodeOptional(
        map['bareMetalVersion'],
        pulumi.decodeString,
      ),
      binaryAuthorization: pulumi.decodeNullableObject(
        map['binaryAuthorization'],
        BinaryAuthorizationResponse.fromMap,
      ),
      clusterOperations: pulumi.decodeNullableObject(
        map['clusterOperations'],
        BareMetalClusterOperationsConfigResponse.fromMap,
      ),
      controlPlane: pulumi.decodeNullableObject(
        map['controlPlane'],
        BareMetalControlPlaneConfigResponse.fromMap,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      deleteTime: pulumi.decodeOptional(map['deleteTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      endpoint: pulumi.decodeOptional(map['endpoint'], pulumi.decodeString),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      fleet: pulumi.decodeNullableObject(map['fleet'], FleetResponse.fromMap),
      loadBalancer: pulumi.decodeNullableObject(
        map['loadBalancer'],
        BareMetalLoadBalancerConfigResponse.fromMap,
      ),
      localName: pulumi.decodeOptional(map['localName'], pulumi.decodeString),
      maintenanceConfig: pulumi.decodeNullableObject(
        map['maintenanceConfig'],
        BareMetalMaintenanceConfigResponse.fromMap,
      ),
      maintenanceStatus: pulumi.decodeNullableObject(
        map['maintenanceStatus'],
        BareMetalMaintenanceStatusResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkConfig: pulumi.decodeNullableObject(
        map['networkConfig'],
        BareMetalNetworkConfigResponse.fromMap,
      ),
      nodeAccessConfig: pulumi.decodeNullableObject(
        map['nodeAccessConfig'],
        BareMetalNodeAccessConfigResponse.fromMap,
      ),
      nodeConfig: pulumi.decodeNullableObject(
        map['nodeConfig'],
        BareMetalWorkloadNodeConfigResponse.fromMap,
      ),
      osEnvironmentConfig: pulumi.decodeNullableObject(
        map['osEnvironmentConfig'],
        BareMetalOsEnvironmentConfigResponse.fromMap,
      ),
      proxy: pulumi.decodeNullableObject(
        map['proxy'],
        BareMetalProxyConfigResponse.fromMap,
      ),
      reconciling: pulumi.decodeOptional(map['reconciling'], pulumi.decodeBool),
      securityConfig: pulumi.decodeNullableObject(
        map['securityConfig'],
        BareMetalSecurityConfigResponse.fromMap,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      status: pulumi.decodeNullableObject(
        map['status'],
        ResourceStatusResponse.fromMap,
      ),
      storage: pulumi.decodeNullableObject(
        map['storage'],
        BareMetalStorageConfigResponse.fromMap,
      ),
      uid: pulumi.decodeOptional(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
      upgradePolicy: pulumi.decodeNullableObject(
        map['upgradePolicy'],
        BareMetalClusterUpgradePolicyResponse.fromMap,
      ),
      validationCheck: pulumi.decodeNullableObject(
        map['validationCheck'],
        ValidationCheckResponse.fromMap,
      ),
    );
  }
}
