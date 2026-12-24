// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bare_metal_cluster_operations_config.dart';
import 'bare_metal_cluster_upgrade_policy.dart';
import 'bare_metal_control_plane_config.dart';
import 'bare_metal_load_balancer_config.dart';
import 'bare_metal_maintenance_config.dart';
import 'bare_metal_network_config.dart';
import 'bare_metal_node_access_config.dart';
import 'bare_metal_os_environment_config.dart';
import 'bare_metal_proxy_config.dart';
import 'bare_metal_security_config.dart';
import 'bare_metal_storage_config.dart';
import 'bare_metal_workload_node_config.dart';
import 'binary_authorization.dart';

/// {@template pulumi_gkeonprem_v1_bare_metal_cluster_args_doc}
/// The set of arguments for BareMetalCluster.
/// {@endtemplate}
/// {@macro pulumi_gkeonprem_v1_bare_metal_cluster_args_doc}
class const BareMetalClusterArgs({
  /// The admin cluster this bare metal user cluster belongs to. This is the full resource name of the admin cluster's fleet membership.
  required final pulumi.Input<String> adminClusterMembership,

  /// Annotations on the bare metal user cluster. This field has the same restrictions as Kubernetes annotations. The total size of all keys and values combined is limited to 256k. Key can have 2 segments: prefix (optional) and name (required), separated by a slash (/). Prefix must be a DNS subdomain. Name must be 63 characters or less, begin and end with alphanumerics, with dashes (-), underscores (_), dots (.), and alphanumerics between.
  final pulumi.Input<Map<String, String>?>? annotations,

  /// Required. User provided identifier that is used as part of the resource name; must conform to RFC-1034 and additionally restrict to lower-cased letters. This comes out roughly to: /^a-z+[a-z0-9]$/
  required final pulumi.Input<String> bareMetalClusterId,

  /// The Anthos clusters on bare metal version for your user cluster.
  required final pulumi.Input<String> bareMetalVersion,

  /// Binary Authorization related configurations.
  final pulumi.Input<BinaryAuthorization?>? binaryAuthorization,

  /// Cluster operations configuration.
  final pulumi.Input<BareMetalClusterOperationsConfig?>? clusterOperations,

  /// Control plane configuration.
  required final pulumi.Input<BareMetalControlPlaneConfig> controlPlane,

  /// A human readable description of this bare metal user cluster.
  final pulumi.Input<String?>? description,

  /// Load balancer configuration.
  required final pulumi.Input<BareMetalLoadBalancerConfig> loadBalancer,
  final pulumi.Input<String?>? location,

  /// Maintenance configuration.
  final pulumi.Input<BareMetalMaintenanceConfig?>? maintenanceConfig,

  /// Immutable. The bare metal user cluster resource name.
  final pulumi.Input<String?>? name,

  /// Network configuration.
  required final pulumi.Input<BareMetalNetworkConfig> networkConfig,

  /// Node access related configurations.
  final pulumi.Input<BareMetalNodeAccessConfig?>? nodeAccessConfig,

  /// Workload node configuration.
  final pulumi.Input<BareMetalWorkloadNodeConfig?>? nodeConfig,

  /// OS environment related configurations.
  final pulumi.Input<BareMetalOsEnvironmentConfig?>? osEnvironmentConfig,
  final pulumi.Input<String?>? project,

  /// Proxy configuration.
  final pulumi.Input<BareMetalProxyConfig?>? proxy,

  /// Security related setting configuration.
  final pulumi.Input<BareMetalSecurityConfig?>? securityConfig,

  /// Storage configuration.
  required final pulumi.Input<BareMetalStorageConfig> storage,

  /// The cluster upgrade policy.
  final pulumi.Input<BareMetalClusterUpgradePolicy?>? upgradePolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminClusterMembership': adminClusterMembership,
      'annotations': ?annotations,
      'bareMetalClusterId': bareMetalClusterId,
      'bareMetalVersion': bareMetalVersion,
      'binaryAuthorization':
          ?pulumi.Input.mapOptionalInputValue<
            BinaryAuthorization,
            Map<String, dynamic>
          >(binaryAuthorization, (value) => value.toMap()),
      'clusterOperations':
          ?pulumi.Input.mapOptionalInputValue<
            BareMetalClusterOperationsConfig,
            Map<String, dynamic>
          >(clusterOperations, (value) => value.toMap()),
      'controlPlane':
          pulumi.Input.mapInputValue<
            BareMetalControlPlaneConfig,
            Map<String, dynamic>
          >(controlPlane, (value) => value.toMap()),
      'description': ?description,
      'loadBalancer':
          pulumi.Input.mapInputValue<
            BareMetalLoadBalancerConfig,
            Map<String, dynamic>
          >(loadBalancer, (value) => value.toMap()),
      'location': ?location,
      'maintenanceConfig':
          ?pulumi.Input.mapOptionalInputValue<
            BareMetalMaintenanceConfig,
            Map<String, dynamic>
          >(maintenanceConfig, (value) => value.toMap()),
      'name': ?name,
      'networkConfig':
          pulumi.Input.mapInputValue<
            BareMetalNetworkConfig,
            Map<String, dynamic>
          >(networkConfig, (value) => value.toMap()),
      'nodeAccessConfig':
          ?pulumi.Input.mapOptionalInputValue<
            BareMetalNodeAccessConfig,
            Map<String, dynamic>
          >(nodeAccessConfig, (value) => value.toMap()),
      'nodeConfig':
          ?pulumi.Input.mapOptionalInputValue<
            BareMetalWorkloadNodeConfig,
            Map<String, dynamic>
          >(nodeConfig, (value) => value.toMap()),
      'osEnvironmentConfig':
          ?pulumi.Input.mapOptionalInputValue<
            BareMetalOsEnvironmentConfig,
            Map<String, dynamic>
          >(osEnvironmentConfig, (value) => value.toMap()),
      'project': ?project,
      'proxy':
          ?pulumi.Input.mapOptionalInputValue<
            BareMetalProxyConfig,
            Map<String, dynamic>
          >(proxy, (value) => value.toMap()),
      'securityConfig':
          ?pulumi.Input.mapOptionalInputValue<
            BareMetalSecurityConfig,
            Map<String, dynamic>
          >(securityConfig, (value) => value.toMap()),
      'storage':
          pulumi.Input.mapInputValue<
            BareMetalStorageConfig,
            Map<String, dynamic>
          >(storage, (value) => value.toMap()),
      'upgradePolicy':
          ?pulumi.Input.mapOptionalInputValue<
            BareMetalClusterUpgradePolicy,
            Map<String, dynamic>
          >(upgradePolicy, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminClusterMembership: pulumi.decodeInput(
        map['adminClusterMembership'],
        pulumi.decodeString,
      ),
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      bareMetalClusterId: pulumi.decodeInput(
        map['bareMetalClusterId'],
        pulumi.decodeString,
      ),
      bareMetalVersion: pulumi.decodeInput(
        map['bareMetalVersion'],
        pulumi.decodeString,
      ),
      binaryAuthorization: pulumi.decodeOptionalObjectInput(
        map['binaryAuthorization'],
        BinaryAuthorization.fromMap,
      ),
      clusterOperations: pulumi.decodeOptionalObjectInput(
        map['clusterOperations'],
        BareMetalClusterOperationsConfig.fromMap,
      ),
      controlPlane: pulumi.decodeObjectInput(
        map['controlPlane'],
        BareMetalControlPlaneConfig.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      loadBalancer: pulumi.decodeObjectInput(
        map['loadBalancer'],
        BareMetalLoadBalancerConfig.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      maintenanceConfig: pulumi.decodeOptionalObjectInput(
        map['maintenanceConfig'],
        BareMetalMaintenanceConfig.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkConfig: pulumi.decodeObjectInput(
        map['networkConfig'],
        BareMetalNetworkConfig.fromMap,
      ),
      nodeAccessConfig: pulumi.decodeOptionalObjectInput(
        map['nodeAccessConfig'],
        BareMetalNodeAccessConfig.fromMap,
      ),
      nodeConfig: pulumi.decodeOptionalObjectInput(
        map['nodeConfig'],
        BareMetalWorkloadNodeConfig.fromMap,
      ),
      osEnvironmentConfig: pulumi.decodeOptionalObjectInput(
        map['osEnvironmentConfig'],
        BareMetalOsEnvironmentConfig.fromMap,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      proxy: pulumi.decodeOptionalObjectInput(
        map['proxy'],
        BareMetalProxyConfig.fromMap,
      ),
      securityConfig: pulumi.decodeOptionalObjectInput(
        map['securityConfig'],
        BareMetalSecurityConfig.fromMap,
      ),
      storage: pulumi.decodeObjectInput(
        map['storage'],
        BareMetalStorageConfig.fromMap,
      ),
      upgradePolicy: pulumi.decodeOptionalObjectInput(
        map['upgradePolicy'],
        BareMetalClusterUpgradePolicy.fromMap,
      ),
    );
  }
}
