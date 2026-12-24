// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_authorization.dart';
import 'cluster_control_plane.dart';
import 'cluster_control_plane_encryption.dart';
import 'cluster_fleet.dart';
import 'cluster_maintenance_policy.dart';
import 'cluster_networking.dart';
import 'cluster_system_addons_config.dart';

/// {@template pulumi_edgecontainer_cluster_cluster_args_doc}
/// The set of arguments for Cluster.
/// {@endtemplate}
/// {@macro pulumi_edgecontainer_cluster_cluster_args_doc}
class const ClusterArgs({
  /// RBAC policy that will be applied and managed by GEC.
  /// Structure is documented below.
  required final pulumi.Input<ClusterAuthorization> authorization,

  /// The configuration of the cluster control plane.
  /// Structure is documented below.
  final pulumi.Input<ClusterControlPlane?>? controlPlane,

  /// Remote control plane disk encryption options. This field is only used when
  /// enabling CMEK support.
  /// Structure is documented below.
  final pulumi.Input<ClusterControlPlaneEncryption?>? controlPlaneEncryption,

  /// The default maximum number of pods per node used if a maximum value is not
  /// specified explicitly for a node pool in this cluster. If unspecified, the
  /// Kubernetes default value will be used.
  final pulumi.Input<int?>? defaultMaxPodsPerNode,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Address pools for cluster data plane external load balancing.
  final pulumi.Input<List<String>?>? externalLoadBalancerIpv4AddressPools,

  /// Fleet related configuration.
  /// Fleets are a Google Cloud concept for logically organizing clusters,
  /// letting you use and manage multi-cluster capabilities and apply
  /// consistent policies across your systems.
  /// Structure is documented below.
  required final pulumi.Input<ClusterFleet> fleet,

  /// User-defined labels for the edgecloud cluster.
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The location of the resource.
  required final pulumi.Input<String> location,

  /// Cluster-wide maintenance policy configuration.
  /// Structure is documented below.
  final pulumi.Input<ClusterMaintenancePolicy?>? maintenancePolicy,

  /// The GDCE cluster name.
  final pulumi.Input<String?>? name,

  /// Fleet related configuration.
  /// Fleets are a Google Cloud concept for logically organizing clusters,
  /// letting you use and manage multi-cluster capabilities and apply
  /// consistent policies across your systems.
  /// Structure is documented below.
  required final pulumi.Input<ClusterNetworking> networking,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The release channel a cluster is subscribed to.
  /// Possible values are: `RELEASE_CHANNEL_UNSPECIFIED`, `NONE`, `REGULAR`.
  final pulumi.Input<String?>? releaseChannel,

  /// Config that customers are allowed to define for GDCE system add-ons.
  /// Structure is documented below.
  final pulumi.Input<ClusterSystemAddonsConfig?>? systemAddonsConfig,

  /// The target cluster version. For example: "1.5.0".
  final pulumi.Input<String?>? targetVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorization':
          pulumi.Input.mapInputValue<
            ClusterAuthorization,
            Map<String, dynamic>
          >(authorization, (value) => value.toMap()),
      'controlPlane':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterControlPlane,
            Map<String, dynamic>
          >(controlPlane, (value) => value.toMap()),
      'controlPlaneEncryption':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterControlPlaneEncryption,
            Map<String, dynamic>
          >(controlPlaneEncryption, (value) => value.toMap()),
      'defaultMaxPodsPerNode': ?defaultMaxPodsPerNode,
      'deletionPolicy': ?deletionPolicy,
      'externalLoadBalancerIpv4AddressPools':
          ?externalLoadBalancerIpv4AddressPools,
      'fleet': pulumi.Input.mapInputValue<ClusterFleet, Map<String, dynamic>>(
        fleet,
        (value) => value.toMap(),
      ),
      'labels': ?labels,
      'location': location,
      'maintenancePolicy':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterMaintenancePolicy,
            Map<String, dynamic>
          >(maintenancePolicy, (value) => value.toMap()),
      'name': ?name,
      'networking':
          pulumi.Input.mapInputValue<ClusterNetworking, Map<String, dynamic>>(
            networking,
            (value) => value.toMap(),
          ),
      'project': ?project,
      'releaseChannel': ?releaseChannel,
      'systemAddonsConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterSystemAddonsConfig,
            Map<String, dynamic>
          >(systemAddonsConfig, (value) => value.toMap()),
      'targetVersion': ?targetVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorization: pulumi.decodeObjectInput(
        map['authorization'],
        ClusterAuthorization.fromMap,
      ),
      controlPlane: pulumi.decodeOptionalObjectInput(
        map['controlPlane'],
        ClusterControlPlane.fromMap,
      ),
      controlPlaneEncryption: pulumi.decodeOptionalObjectInput(
        map['controlPlaneEncryption'],
        ClusterControlPlaneEncryption.fromMap,
      ),
      defaultMaxPodsPerNode: pulumi.decodeOptionalInput(
        map['defaultMaxPodsPerNode'],
        pulumi.decodeInt,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      externalLoadBalancerIpv4AddressPools: pulumi.decodeOptionalInput(
        map['externalLoadBalancerIpv4AddressPools'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      fleet: pulumi.decodeObjectInput(map['fleet'], ClusterFleet.fromMap),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      maintenancePolicy: pulumi.decodeOptionalObjectInput(
        map['maintenancePolicy'],
        ClusterMaintenancePolicy.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networking: pulumi.decodeObjectInput(
        map['networking'],
        ClusterNetworking.fromMap,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      releaseChannel: pulumi.decodeOptionalInput(
        map['releaseChannel'],
        pulumi.decodeString,
      ),
      systemAddonsConfig: pulumi.decodeOptionalObjectInput(
        map['systemAddonsConfig'],
        ClusterSystemAddonsConfig.fromMap,
      ),
      targetVersion: pulumi.decodeOptionalInput(
        map['targetVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
