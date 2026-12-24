// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bare_metal_admin_cluster_operations_config_response.dart';
import 'bare_metal_admin_control_plane_config_response.dart';
import 'bare_metal_admin_load_balancer_config_response.dart';
import 'bare_metal_admin_maintenance_config_response.dart';
import 'bare_metal_admin_maintenance_status_response.dart';
import 'bare_metal_admin_network_config_response.dart';
import 'bare_metal_admin_node_access_config_response.dart';
import 'bare_metal_admin_os_environment_config_response.dart';
import 'bare_metal_admin_proxy_config_response.dart';
import 'bare_metal_admin_security_config_response.dart';
import 'bare_metal_admin_storage_config_response.dart';
import 'bare_metal_admin_workload_node_config_response.dart';
import 'binary_authorization_response.dart';
import 'fleet_response.dart';
import 'resource_status_response.dart';
import 'validation_check_response.dart';

/// Result data returned by getBareMetalAdminCluster.
class const GetBareMetalAdminClusterResult({
  /// Annotations on the bare metal admin cluster. This field has the same restrictions as Kubernetes annotations. The total size of all keys and values combined is limited to 256k. Key can have 2 segments: prefix (optional) and name (required), separated by a slash (/). Prefix must be a DNS subdomain. Name must be 63 characters or less, begin and end with alphanumerics, with dashes (-), underscores (_), dots (.), and alphanumerics between.
  final Map<String, String>? annotations,

  /// The Anthos clusters on bare metal version for the bare metal admin cluster.
  final String? bareMetalVersion,

  /// Binary Authorization related configurations.
  final BinaryAuthorizationResponse? binaryAuthorization,

  /// Cluster operations configuration.
  final BareMetalAdminClusterOperationsConfigResponse? clusterOperations,

  /// Control plane configuration.
  final BareMetalAdminControlPlaneConfigResponse? controlPlane,

  /// The time at which this bare metal admin cluster was created.
  final String? createTime,

  /// The time at which this bare metal admin cluster was deleted. If the resource is not deleted, this must be empty
  final String? deleteTime,

  /// A human readable description of this bare metal admin cluster.
  final String? description,

  /// The IP address name of bare metal admin cluster's API server.
  final String? endpoint,

  /// This checksum is computed by the server based on the value of other fields, and may be sent on update and delete requests to ensure the client has an up-to-date value before proceeding. Allows clients to perform consistent read-modify-writes through optimistic concurrency control.
  final String? etag,

  /// Fleet configuration for the cluster.
  final FleetResponse? fleet,

  /// Load balancer configuration.
  final BareMetalAdminLoadBalancerConfigResponse? loadBalancer,

  /// The object name of the bare metal cluster custom resource. This field is used to support conflicting names when enrolling existing clusters to the API. When used as a part of cluster enrollment, this field will differ from the ID in the resource name. For new clusters, this field will match the user provided cluster name and be visible in the last component of the resource name. It is not modifiable. All users should use this name to access their cluster using gkectl or kubectl and should expect to see the local name when viewing admin cluster controller logs.
  final String? localName,

  /// Maintenance configuration.
  final BareMetalAdminMaintenanceConfigResponse? maintenanceConfig,

  /// MaintenanceStatus representing state of maintenance.
  final BareMetalAdminMaintenanceStatusResponse? maintenanceStatus,

  /// Immutable. The bare metal admin cluster resource name.
  final String? name,

  /// Network configuration.
  final BareMetalAdminNetworkConfigResponse? networkConfig,

  /// Node access related configurations.
  final BareMetalAdminNodeAccessConfigResponse? nodeAccessConfig,

  /// Workload node configuration.
  final BareMetalAdminWorkloadNodeConfigResponse? nodeConfig,

  /// OS environment related configurations.
  final BareMetalAdminOsEnvironmentConfigResponse? osEnvironmentConfig,

  /// Proxy configuration.
  final BareMetalAdminProxyConfigResponse? proxy,

  /// If set, there are currently changes in flight to the bare metal Admin Cluster.
  final bool? reconciling,

  /// Security related configuration.
  final BareMetalAdminSecurityConfigResponse? securityConfig,

  /// The current state of the bare metal admin cluster.
  final String? state,

  /// ResourceStatus representing detailed cluster status.
  final ResourceStatusResponse? status,

  /// Storage configuration.
  final BareMetalAdminStorageConfigResponse? storage,

  /// The unique identifier of the bare metal admin cluster.
  final String? uid,

  /// The time at which this bare metal admin cluster was last updated.
  final String? updateTime,

  /// ValidationCheck representing the result of the preflight check.
  final ValidationCheckResponse? validationCheck,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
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
      'validationCheck': ?validationCheck?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
        BareMetalAdminClusterOperationsConfigResponse.fromMap,
      ),
      controlPlane: pulumi.decodeNullableObject(
        map['controlPlane'],
        BareMetalAdminControlPlaneConfigResponse.fromMap,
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
        BareMetalAdminLoadBalancerConfigResponse.fromMap,
      ),
      localName: pulumi.decodeOptional(map['localName'], pulumi.decodeString),
      maintenanceConfig: pulumi.decodeNullableObject(
        map['maintenanceConfig'],
        BareMetalAdminMaintenanceConfigResponse.fromMap,
      ),
      maintenanceStatus: pulumi.decodeNullableObject(
        map['maintenanceStatus'],
        BareMetalAdminMaintenanceStatusResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkConfig: pulumi.decodeNullableObject(
        map['networkConfig'],
        BareMetalAdminNetworkConfigResponse.fromMap,
      ),
      nodeAccessConfig: pulumi.decodeNullableObject(
        map['nodeAccessConfig'],
        BareMetalAdminNodeAccessConfigResponse.fromMap,
      ),
      nodeConfig: pulumi.decodeNullableObject(
        map['nodeConfig'],
        BareMetalAdminWorkloadNodeConfigResponse.fromMap,
      ),
      osEnvironmentConfig: pulumi.decodeNullableObject(
        map['osEnvironmentConfig'],
        BareMetalAdminOsEnvironmentConfigResponse.fromMap,
      ),
      proxy: pulumi.decodeNullableObject(
        map['proxy'],
        BareMetalAdminProxyConfigResponse.fromMap,
      ),
      reconciling: pulumi.decodeOptional(map['reconciling'], pulumi.decodeBool),
      securityConfig: pulumi.decodeNullableObject(
        map['securityConfig'],
        BareMetalAdminSecurityConfigResponse.fromMap,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      status: pulumi.decodeNullableObject(
        map['status'],
        ResourceStatusResponse.fromMap,
      ),
      storage: pulumi.decodeNullableObject(
        map['storage'],
        BareMetalAdminStorageConfigResponse.fromMap,
      ),
      uid: pulumi.decodeOptional(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
      validationCheck: pulumi.decodeNullableObject(
        map['validationCheck'],
        ValidationCheckResponse.fromMap,
      ),
    );
  }
}
