// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bare_metal_cluster_binary_authorization.dart';
import 'bare_metal_cluster_cluster_operations.dart';
import 'bare_metal_cluster_control_plane.dart';
import 'bare_metal_cluster_load_balancer.dart';
import 'bare_metal_cluster_maintenance_config.dart';
import 'bare_metal_cluster_network_config.dart';
import 'bare_metal_cluster_node_access_config.dart';
import 'bare_metal_cluster_node_config.dart';
import 'bare_metal_cluster_os_environment_config.dart';
import 'bare_metal_cluster_proxy.dart';
import 'bare_metal_cluster_security_config.dart';
import 'bare_metal_cluster_storage.dart';
import 'bare_metal_cluster_upgrade_policy.dart';

/// {@template pulumi_gkeonprem_bare_metal_cluster_bare_metal_cluster_args_doc}
/// The set of arguments for BareMetalCluster.
/// {@endtemplate}
/// {@macro pulumi_gkeonprem_bare_metal_cluster_bare_metal_cluster_args_doc}
class const BareMetalClusterArgs({
  /// The Admin Cluster this Bare Metal User Cluster belongs to.
  /// This is the full resource name of the Admin Cluster's hub membership.
  required final pulumi.Input<String> adminClusterMembership,

  /// Annotations on the Bare Metal User Cluster.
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

  /// A human readable description of this Bare Metal User Cluster.
  required final pulumi.Input<String> bareMetalVersion,

  /// Binary Authorization related configurations.
  /// Structure is documented below.
  final pulumi.Input<BareMetalClusterBinaryAuthorization?>? binaryAuthorization,

  /// Specifies the User Cluster's observability infrastructure.
  /// Structure is documented below.
  final pulumi.Input<BareMetalClusterClusterOperations?>? clusterOperations,

  /// Specifies the control plane configuration.
  /// Structure is documented below.
  required final pulumi.Input<BareMetalClusterControlPlane> controlPlane,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// A human readable description of this Bare Metal User Cluster.
  final pulumi.Input<String?>? description,

  /// Specifies the load balancer configuration.
  /// Structure is documented below.
  required final pulumi.Input<BareMetalClusterLoadBalancer> loadBalancer,

  /// The location of the resource.
  required final pulumi.Input<String> location,

  /// Specifies the workload node configurations.
  /// Structure is documented below.
  final pulumi.Input<BareMetalClusterMaintenanceConfig?>? maintenanceConfig,

  /// The bare metal cluster name.
  final pulumi.Input<String?>? name,

  /// Network configuration.
  /// Structure is documented below.
  required final pulumi.Input<BareMetalClusterNetworkConfig> networkConfig,

  /// Specifies the node access related settings for the bare metal user cluster.
  /// Structure is documented below.
  final pulumi.Input<BareMetalClusterNodeAccessConfig?>? nodeAccessConfig,

  /// Specifies the workload node configurations.
  /// Structure is documented below.
  final pulumi.Input<BareMetalClusterNodeConfig?>? nodeConfig,

  /// OS environment related configurations.
  /// Structure is documented below.
  final pulumi.Input<BareMetalClusterOsEnvironmentConfig?>? osEnvironmentConfig,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Specifies the cluster proxy configuration.
  /// Structure is documented below.
  final pulumi.Input<BareMetalClusterProxy?>? proxy,

  /// Specifies the security related settings for the Bare Metal User Cluster.
  /// Structure is documented below.
  final pulumi.Input<BareMetalClusterSecurityConfig?>? securityConfig,

  /// Specifies the cluster storage configuration.
  /// Structure is documented below.
  required final pulumi.Input<BareMetalClusterStorage> storage,

  /// The cluster upgrade policy.
  /// Structure is documented below.
  final pulumi.Input<BareMetalClusterUpgradePolicy?>? upgradePolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminClusterMembership': adminClusterMembership,
      'annotations': ?annotations,
      'bareMetalVersion': bareMetalVersion,
      'binaryAuthorization':
          ?pulumi.Input.mapOptionalInputValue<
            BareMetalClusterBinaryAuthorization,
            Map<String, dynamic>
          >(binaryAuthorization, (value) => value.toMap()),
      'clusterOperations':
          ?pulumi.Input.mapOptionalInputValue<
            BareMetalClusterClusterOperations,
            Map<String, dynamic>
          >(clusterOperations, (value) => value.toMap()),
      'controlPlane':
          pulumi.Input.mapInputValue<
            BareMetalClusterControlPlane,
            Map<String, dynamic>
          >(controlPlane, (value) => value.toMap()),
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'loadBalancer':
          pulumi.Input.mapInputValue<
            BareMetalClusterLoadBalancer,
            Map<String, dynamic>
          >(loadBalancer, (value) => value.toMap()),
      'location': location,
      'maintenanceConfig':
          ?pulumi.Input.mapOptionalInputValue<
            BareMetalClusterMaintenanceConfig,
            Map<String, dynamic>
          >(maintenanceConfig, (value) => value.toMap()),
      'name': ?name,
      'networkConfig':
          pulumi.Input.mapInputValue<
            BareMetalClusterNetworkConfig,
            Map<String, dynamic>
          >(networkConfig, (value) => value.toMap()),
      'nodeAccessConfig':
          ?pulumi.Input.mapOptionalInputValue<
            BareMetalClusterNodeAccessConfig,
            Map<String, dynamic>
          >(nodeAccessConfig, (value) => value.toMap()),
      'nodeConfig':
          ?pulumi.Input.mapOptionalInputValue<
            BareMetalClusterNodeConfig,
            Map<String, dynamic>
          >(nodeConfig, (value) => value.toMap()),
      'osEnvironmentConfig':
          ?pulumi.Input.mapOptionalInputValue<
            BareMetalClusterOsEnvironmentConfig,
            Map<String, dynamic>
          >(osEnvironmentConfig, (value) => value.toMap()),
      'project': ?project,
      'proxy':
          ?pulumi.Input.mapOptionalInputValue<
            BareMetalClusterProxy,
            Map<String, dynamic>
          >(proxy, (value) => value.toMap()),
      'securityConfig':
          ?pulumi.Input.mapOptionalInputValue<
            BareMetalClusterSecurityConfig,
            Map<String, dynamic>
          >(securityConfig, (value) => value.toMap()),
      'storage':
          pulumi.Input.mapInputValue<
            BareMetalClusterStorage,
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
      bareMetalVersion: pulumi.decodeInput(
        map['bareMetalVersion'],
        pulumi.decodeString,
      ),
      binaryAuthorization: pulumi.decodeOptionalObjectInput(
        map['binaryAuthorization'],
        BareMetalClusterBinaryAuthorization.fromMap,
      ),
      clusterOperations: pulumi.decodeOptionalObjectInput(
        map['clusterOperations'],
        BareMetalClusterClusterOperations.fromMap,
      ),
      controlPlane: pulumi.decodeObjectInput(
        map['controlPlane'],
        BareMetalClusterControlPlane.fromMap,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      loadBalancer: pulumi.decodeObjectInput(
        map['loadBalancer'],
        BareMetalClusterLoadBalancer.fromMap,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      maintenanceConfig: pulumi.decodeOptionalObjectInput(
        map['maintenanceConfig'],
        BareMetalClusterMaintenanceConfig.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkConfig: pulumi.decodeObjectInput(
        map['networkConfig'],
        BareMetalClusterNetworkConfig.fromMap,
      ),
      nodeAccessConfig: pulumi.decodeOptionalObjectInput(
        map['nodeAccessConfig'],
        BareMetalClusterNodeAccessConfig.fromMap,
      ),
      nodeConfig: pulumi.decodeOptionalObjectInput(
        map['nodeConfig'],
        BareMetalClusterNodeConfig.fromMap,
      ),
      osEnvironmentConfig: pulumi.decodeOptionalObjectInput(
        map['osEnvironmentConfig'],
        BareMetalClusterOsEnvironmentConfig.fromMap,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      proxy: pulumi.decodeOptionalObjectInput(
        map['proxy'],
        BareMetalClusterProxy.fromMap,
      ),
      securityConfig: pulumi.decodeOptionalObjectInput(
        map['securityConfig'],
        BareMetalClusterSecurityConfig.fromMap,
      ),
      storage: pulumi.decodeObjectInput(
        map['storage'],
        BareMetalClusterStorage.fromMap,
      ),
      upgradePolicy: pulumi.decodeOptionalObjectInput(
        map['upgradePolicy'],
        BareMetalClusterUpgradePolicy.fromMap,
      ),
    );
  }
}
