// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bare_metal_admin_cluster_operations_config.dart';
import 'bare_metal_admin_control_plane_config.dart';
import 'bare_metal_admin_load_balancer_config.dart';
import 'bare_metal_admin_maintenance_config.dart';
import 'bare_metal_admin_network_config.dart';
import 'bare_metal_admin_node_access_config.dart';
import 'bare_metal_admin_os_environment_config.dart';
import 'bare_metal_admin_proxy_config.dart';
import 'bare_metal_admin_security_config.dart';
import 'bare_metal_admin_storage_config.dart';
import 'bare_metal_admin_workload_node_config.dart';
import 'binary_authorization.dart';

/// {@template pulumi_gkeonprem_v1_bare_metal_admin_cluster_args_doc}
/// The set of arguments for BareMetalAdminCluster.
/// {@endtemplate}
/// {@macro pulumi_gkeonprem_v1_bare_metal_admin_cluster_args_doc}
class const BareMetalAdminClusterArgs({
  /// Annotations on the bare metal admin cluster. This field has the same restrictions as Kubernetes annotations. The total size of all keys and values combined is limited to 256k. Key can have 2 segments: prefix (optional) and name (required), separated by a slash (/). Prefix must be a DNS subdomain. Name must be 63 characters or less, begin and end with alphanumerics, with dashes (-), underscores (_), dots (.), and alphanumerics between.
  final pulumi.Input<Map<String, String>?>? annotations,

  /// Required. User provided identifier that is used as part of the resource name; must conform to RFC-1034 and additionally restrict to lower-cased letters. This comes out roughly to: /^a-z+[a-z0-9]$/
  required final pulumi.Input<String> bareMetalAdminClusterId,

  /// The Anthos clusters on bare metal version for the bare metal admin cluster.
  final pulumi.Input<String?>? bareMetalVersion,

  /// Binary Authorization related configurations.
  final pulumi.Input<BinaryAuthorization?>? binaryAuthorization,

  /// Cluster operations configuration.
  final pulumi.Input<BareMetalAdminClusterOperationsConfig?>? clusterOperations,

  /// Control plane configuration.
  final pulumi.Input<BareMetalAdminControlPlaneConfig?>? controlPlane,

  /// A human readable description of this bare metal admin cluster.
  final pulumi.Input<String?>? description,

  /// This checksum is computed by the server based on the value of other fields, and may be sent on update and delete requests to ensure the client has an up-to-date value before proceeding. Allows clients to perform consistent read-modify-writes through optimistic concurrency control.
  final pulumi.Input<String?>? etag,

  /// Load balancer configuration.
  final pulumi.Input<BareMetalAdminLoadBalancerConfig?>? loadBalancer,
  final pulumi.Input<String?>? location,

  /// Maintenance configuration.
  final pulumi.Input<BareMetalAdminMaintenanceConfig?>? maintenanceConfig,

  /// Immutable. The bare metal admin cluster resource name.
  final pulumi.Input<String?>? name,

  /// Network configuration.
  final pulumi.Input<BareMetalAdminNetworkConfig?>? networkConfig,

  /// Node access related configurations.
  final pulumi.Input<BareMetalAdminNodeAccessConfig?>? nodeAccessConfig,

  /// Workload node configuration.
  final pulumi.Input<BareMetalAdminWorkloadNodeConfig?>? nodeConfig,

  /// OS environment related configurations.
  final pulumi.Input<BareMetalAdminOsEnvironmentConfig?>? osEnvironmentConfig,
  final pulumi.Input<String?>? project,

  /// Proxy configuration.
  final pulumi.Input<BareMetalAdminProxyConfig?>? proxy,

  /// Security related configuration.
  final pulumi.Input<BareMetalAdminSecurityConfig?>? securityConfig,

  /// Storage configuration.
  final pulumi.Input<BareMetalAdminStorageConfig?>? storage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'bareMetalAdminClusterId': bareMetalAdminClusterId,
      'bareMetalVersion': ?bareMetalVersion,
      'binaryAuthorization':
          ?pulumi.Input.mapOptionalInputValue<
            BinaryAuthorization,
            Map<String, dynamic>
          >(binaryAuthorization, (value) => value.toMap()),
      'clusterOperations':
          ?pulumi.Input.mapOptionalInputValue<
            BareMetalAdminClusterOperationsConfig,
            Map<String, dynamic>
          >(clusterOperations, (value) => value.toMap()),
      'controlPlane':
          ?pulumi.Input.mapOptionalInputValue<
            BareMetalAdminControlPlaneConfig,
            Map<String, dynamic>
          >(controlPlane, (value) => value.toMap()),
      'description': ?description,
      'etag': ?etag,
      'loadBalancer':
          ?pulumi.Input.mapOptionalInputValue<
            BareMetalAdminLoadBalancerConfig,
            Map<String, dynamic>
          >(loadBalancer, (value) => value.toMap()),
      'location': ?location,
      'maintenanceConfig':
          ?pulumi.Input.mapOptionalInputValue<
            BareMetalAdminMaintenanceConfig,
            Map<String, dynamic>
          >(maintenanceConfig, (value) => value.toMap()),
      'name': ?name,
      'networkConfig':
          ?pulumi.Input.mapOptionalInputValue<
            BareMetalAdminNetworkConfig,
            Map<String, dynamic>
          >(networkConfig, (value) => value.toMap()),
      'nodeAccessConfig':
          ?pulumi.Input.mapOptionalInputValue<
            BareMetalAdminNodeAccessConfig,
            Map<String, dynamic>
          >(nodeAccessConfig, (value) => value.toMap()),
      'nodeConfig':
          ?pulumi.Input.mapOptionalInputValue<
            BareMetalAdminWorkloadNodeConfig,
            Map<String, dynamic>
          >(nodeConfig, (value) => value.toMap()),
      'osEnvironmentConfig':
          ?pulumi.Input.mapOptionalInputValue<
            BareMetalAdminOsEnvironmentConfig,
            Map<String, dynamic>
          >(osEnvironmentConfig, (value) => value.toMap()),
      'project': ?project,
      'proxy':
          ?pulumi.Input.mapOptionalInputValue<
            BareMetalAdminProxyConfig,
            Map<String, dynamic>
          >(proxy, (value) => value.toMap()),
      'securityConfig':
          ?pulumi.Input.mapOptionalInputValue<
            BareMetalAdminSecurityConfig,
            Map<String, dynamic>
          >(securityConfig, (value) => value.toMap()),
      'storage':
          ?pulumi.Input.mapOptionalInputValue<
            BareMetalAdminStorageConfig,
            Map<String, dynamic>
          >(storage, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      bareMetalAdminClusterId: pulumi.decodeInput(
        map['bareMetalAdminClusterId'],
        pulumi.decodeString,
      ),
      bareMetalVersion: pulumi.decodeOptionalInput(
        map['bareMetalVersion'],
        pulumi.decodeString,
      ),
      binaryAuthorization: pulumi.decodeOptionalObjectInput(
        map['binaryAuthorization'],
        BinaryAuthorization.fromMap,
      ),
      clusterOperations: pulumi.decodeOptionalObjectInput(
        map['clusterOperations'],
        BareMetalAdminClusterOperationsConfig.fromMap,
      ),
      controlPlane: pulumi.decodeOptionalObjectInput(
        map['controlPlane'],
        BareMetalAdminControlPlaneConfig.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      loadBalancer: pulumi.decodeOptionalObjectInput(
        map['loadBalancer'],
        BareMetalAdminLoadBalancerConfig.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      maintenanceConfig: pulumi.decodeOptionalObjectInput(
        map['maintenanceConfig'],
        BareMetalAdminMaintenanceConfig.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkConfig: pulumi.decodeOptionalObjectInput(
        map['networkConfig'],
        BareMetalAdminNetworkConfig.fromMap,
      ),
      nodeAccessConfig: pulumi.decodeOptionalObjectInput(
        map['nodeAccessConfig'],
        BareMetalAdminNodeAccessConfig.fromMap,
      ),
      nodeConfig: pulumi.decodeOptionalObjectInput(
        map['nodeConfig'],
        BareMetalAdminWorkloadNodeConfig.fromMap,
      ),
      osEnvironmentConfig: pulumi.decodeOptionalObjectInput(
        map['osEnvironmentConfig'],
        BareMetalAdminOsEnvironmentConfig.fromMap,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      proxy: pulumi.decodeOptionalObjectInput(
        map['proxy'],
        BareMetalAdminProxyConfig.fromMap,
      ),
      securityConfig: pulumi.decodeOptionalObjectInput(
        map['securityConfig'],
        BareMetalAdminSecurityConfig.fromMap,
      ),
      storage: pulumi.decodeOptionalObjectInput(
        map['storage'],
        BareMetalAdminStorageConfig.fromMap,
      ),
    );
  }
}
