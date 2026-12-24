// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bare_metal_admin_cluster_cluster_operations.dart';
import 'bare_metal_admin_cluster_control_plane.dart';
import 'bare_metal_admin_cluster_load_balancer.dart';
import 'bare_metal_admin_cluster_maintenance_config.dart';
import 'bare_metal_admin_cluster_network_config.dart';
import 'bare_metal_admin_cluster_node_access_config.dart';
import 'bare_metal_admin_cluster_node_config.dart';
import 'bare_metal_admin_cluster_proxy.dart';
import 'bare_metal_admin_cluster_security_config.dart';
import 'bare_metal_admin_cluster_storage.dart';

/// {@template pulumi_gkeonprem_bare_metal_admin_cluster_bare_metal_admin_cluster_args_doc}
/// The set of arguments for BareMetalAdminCluster.
/// {@endtemplate}
/// {@macro pulumi_gkeonprem_bare_metal_admin_cluster_bare_metal_admin_cluster_args_doc}
class const BareMetalAdminClusterArgs({
  /// Annotations on the Bare Metal Admin Cluster.
  /// This field has the same restrictions as Kubernetes annotations.
  /// The total size of all keys and values combined is limited to 256k.
  /// Key can have 2 segments: prefix (optional) and name (required),
  /// separated by a slash (/).
  /// Prefix must be a DNS subdomain.
  /// Name must be 63 characters or less, begin and end with alphanumerics,
  /// with dashes (-), underscores (_), dots (.), and alphanumerics between.
  ///
  /// **Note**: This field is non-authoritative, and will only manage the annotations present in your configuration.
  /// Please refer to the field `effectiveAnnotations` for all of the annotations present on the resource.
  final pulumi.Input<Map<String, String>?>? annotations,

  /// A human readable description of this Bare Metal Admin Cluster.
  final pulumi.Input<String?>? bareMetalVersion,

  /// Specifies the Admin Cluster's observability infrastructure.
  /// Structure is documented below.
  final pulumi.Input<BareMetalAdminClusterClusterOperations?>?
  clusterOperations,

  /// Specifies the control plane configuration.
  /// Structure is documented below.
  final pulumi.Input<BareMetalAdminClusterControlPlane?>? controlPlane,

  /// A human readable description of this Bare Metal Admin Cluster.
  final pulumi.Input<String?>? description,

  /// Specifies the load balancer configuration.
  /// Structure is documented below.
  final pulumi.Input<BareMetalAdminClusterLoadBalancer?>? loadBalancer,

  /// The location of the resource.
  required final pulumi.Input<String> location,

  /// Specifies the workload node configurations.
  /// Structure is documented below.
  final pulumi.Input<BareMetalAdminClusterMaintenanceConfig?>?
  maintenanceConfig,

  /// The bare metal admin cluster name.
  final pulumi.Input<String?>? name,

  /// Network configuration.
  /// Structure is documented below.
  final pulumi.Input<BareMetalAdminClusterNetworkConfig?>? networkConfig,

  /// Specifies the node access related settings for the bare metal user cluster.
  /// Structure is documented below.
  final pulumi.Input<BareMetalAdminClusterNodeAccessConfig?>? nodeAccessConfig,

  /// Specifies the workload node configurations.
  /// Structure is documented below.
  final pulumi.Input<BareMetalAdminClusterNodeConfig?>? nodeConfig,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Specifies the cluster proxy configuration.
  /// Structure is documented below.
  final pulumi.Input<BareMetalAdminClusterProxy?>? proxy,

  /// Specifies the security related settings for the Bare Metal User Cluster.
  /// Structure is documented below.
  final pulumi.Input<BareMetalAdminClusterSecurityConfig?>? securityConfig,

  /// Specifies the cluster storage configuration.
  /// Structure is documented below.
  final pulumi.Input<BareMetalAdminClusterStorage?>? storage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'bareMetalVersion': ?bareMetalVersion,
      'clusterOperations':
          ?pulumi.Input.mapOptionalInputValue<
            BareMetalAdminClusterClusterOperations,
            Map<String, dynamic>
          >(clusterOperations, (value) => value.toMap()),
      'controlPlane':
          ?pulumi.Input.mapOptionalInputValue<
            BareMetalAdminClusterControlPlane,
            Map<String, dynamic>
          >(controlPlane, (value) => value.toMap()),
      'description': ?description,
      'loadBalancer':
          ?pulumi.Input.mapOptionalInputValue<
            BareMetalAdminClusterLoadBalancer,
            Map<String, dynamic>
          >(loadBalancer, (value) => value.toMap()),
      'location': location,
      'maintenanceConfig':
          ?pulumi.Input.mapOptionalInputValue<
            BareMetalAdminClusterMaintenanceConfig,
            Map<String, dynamic>
          >(maintenanceConfig, (value) => value.toMap()),
      'name': ?name,
      'networkConfig':
          ?pulumi.Input.mapOptionalInputValue<
            BareMetalAdminClusterNetworkConfig,
            Map<String, dynamic>
          >(networkConfig, (value) => value.toMap()),
      'nodeAccessConfig':
          ?pulumi.Input.mapOptionalInputValue<
            BareMetalAdminClusterNodeAccessConfig,
            Map<String, dynamic>
          >(nodeAccessConfig, (value) => value.toMap()),
      'nodeConfig':
          ?pulumi.Input.mapOptionalInputValue<
            BareMetalAdminClusterNodeConfig,
            Map<String, dynamic>
          >(nodeConfig, (value) => value.toMap()),
      'project': ?project,
      'proxy':
          ?pulumi.Input.mapOptionalInputValue<
            BareMetalAdminClusterProxy,
            Map<String, dynamic>
          >(proxy, (value) => value.toMap()),
      'securityConfig':
          ?pulumi.Input.mapOptionalInputValue<
            BareMetalAdminClusterSecurityConfig,
            Map<String, dynamic>
          >(securityConfig, (value) => value.toMap()),
      'storage':
          ?pulumi.Input.mapOptionalInputValue<
            BareMetalAdminClusterStorage,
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
      bareMetalVersion: pulumi.decodeOptionalInput(
        map['bareMetalVersion'],
        pulumi.decodeString,
      ),
      clusterOperations: pulumi.decodeOptionalObjectInput(
        map['clusterOperations'],
        BareMetalAdminClusterClusterOperations.fromMap,
      ),
      controlPlane: pulumi.decodeOptionalObjectInput(
        map['controlPlane'],
        BareMetalAdminClusterControlPlane.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      loadBalancer: pulumi.decodeOptionalObjectInput(
        map['loadBalancer'],
        BareMetalAdminClusterLoadBalancer.fromMap,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      maintenanceConfig: pulumi.decodeOptionalObjectInput(
        map['maintenanceConfig'],
        BareMetalAdminClusterMaintenanceConfig.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkConfig: pulumi.decodeOptionalObjectInput(
        map['networkConfig'],
        BareMetalAdminClusterNetworkConfig.fromMap,
      ),
      nodeAccessConfig: pulumi.decodeOptionalObjectInput(
        map['nodeAccessConfig'],
        BareMetalAdminClusterNodeAccessConfig.fromMap,
      ),
      nodeConfig: pulumi.decodeOptionalObjectInput(
        map['nodeConfig'],
        BareMetalAdminClusterNodeConfig.fromMap,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      proxy: pulumi.decodeOptionalObjectInput(
        map['proxy'],
        BareMetalAdminClusterProxy.fromMap,
      ),
      securityConfig: pulumi.decodeOptionalObjectInput(
        map['securityConfig'],
        BareMetalAdminClusterSecurityConfig.fromMap,
      ),
      storage: pulumi.decodeOptionalObjectInput(
        map['storage'],
        BareMetalAdminClusterStorage.fromMap,
      ),
    );
  }
}
