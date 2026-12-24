// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'authorization.dart';
import 'vmware_aagconfig.dart';
import 'vmware_auto_repair_config.dart';
import 'vmware_cluster_upgrade_policy.dart';
import 'vmware_control_plane_node_config.dart';
import 'vmware_dataplane_v2_config.dart';
import 'vmware_load_balancer_config.dart';
import 'vmware_network_config.dart';
import 'vmware_storage_config.dart';
import 'vmware_vcenter_config.dart';

/// {@template pulumi_gkeonprem_v1_vmware_cluster_args_doc}
/// The set of arguments for VmwareCluster.
/// {@endtemplate}
/// {@macro pulumi_gkeonprem_v1_vmware_cluster_args_doc}
class const VmwareClusterArgs({
  /// The admin cluster this VMware user cluster belongs to. This is the full resource name of the admin cluster's fleet membership. In the future, references to other resource types might be allowed if admin clusters are modeled as their own resources.
  required final pulumi.Input<String> adminClusterMembership,

  /// Annotations on the VMware user cluster. This field has the same restrictions as Kubernetes annotations. The total size of all keys and values combined is limited to 256k. Key can have 2 segments: prefix (optional) and name (required), separated by a slash (/). Prefix must be a DNS subdomain. Name must be 63 characters or less, begin and end with alphanumerics, with dashes (-), underscores (_), dots (.), and alphanumerics between.
  final pulumi.Input<Map<String, String>?>? annotations,

  /// AAGConfig specifies whether to spread VMware user cluster nodes across at least three physical hosts in the datacenter.
  final pulumi.Input<VmwareAAGConfig?>? antiAffinityGroups,

  /// RBAC policy that will be applied and managed by the Anthos On-Prem API.
  final pulumi.Input<Authorization?>? authorization,

  /// Configuration for auto repairing.
  final pulumi.Input<VmwareAutoRepairConfig?>? autoRepairConfig,

  /// VMware user cluster control plane nodes must have either 1 or 3 replicas.
  final pulumi.Input<VmwareControlPlaneNodeConfig?>? controlPlaneNode,

  /// VmwareDataplaneV2Config specifies configuration for Dataplane V2.
  final pulumi.Input<VmwareDataplaneV2Config?>? dataplaneV2,

  /// A human readable description of this VMware user cluster.
  final pulumi.Input<String?>? description,

  /// Disable bundled ingress.
  final pulumi.Input<bool?>? disableBundledIngress,

  /// Enable control plane V2. Default to false.
  final pulumi.Input<bool?>? enableControlPlaneV2,

  /// This checksum is computed by the server based on the value of other fields, and may be sent on update and delete requests to ensure the client has an up-to-date value before proceeding. Allows clients to perform consistent read-modify-writes through optimistic concurrency control.
  final pulumi.Input<String?>? etag,

  /// Load balancer configuration.
  final pulumi.Input<VmwareLoadBalancerConfig?>? loadBalancer,
  final pulumi.Input<String?>? location,

  /// Immutable. The VMware user cluster resource name.
  final pulumi.Input<String?>? name,

  /// The VMware user cluster network configuration.
  final pulumi.Input<VmwareNetworkConfig?>? networkConfig,

  /// The Anthos clusters on the VMware version for your user cluster.
  required final pulumi.Input<String> onPremVersion,
  final pulumi.Input<String?>? project,

  /// Storage configuration.
  final pulumi.Input<VmwareStorageConfig?>? storage,

  /// Specifies upgrade policy for the cluster.
  final pulumi.Input<VmwareClusterUpgradePolicy?>? upgradePolicy,

  /// VmwareVCenterConfig specifies vCenter config for the user cluster. If unspecified, it is inherited from the admin cluster.
  final pulumi.Input<VmwareVCenterConfig?>? vcenter,

  /// Enable VM tracking.
  final pulumi.Input<bool?>? vmTrackingEnabled,

  /// User provided identifier that is used as part of the resource name; This value must be up to 40 characters and follow RFC-1123 (https://tools.ietf.org/html/rfc1123) format.
  final pulumi.Input<String?>? vmwareClusterId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminClusterMembership': adminClusterMembership,
      'annotations': ?annotations,
      'antiAffinityGroups':
          ?pulumi.Input.mapOptionalInputValue<
            VmwareAAGConfig,
            Map<String, dynamic>
          >(antiAffinityGroups, (value) => value.toMap()),
      'authorization':
          ?pulumi.Input.mapOptionalInputValue<
            Authorization,
            Map<String, dynamic>
          >(authorization, (value) => value.toMap()),
      'autoRepairConfig':
          ?pulumi.Input.mapOptionalInputValue<
            VmwareAutoRepairConfig,
            Map<String, dynamic>
          >(autoRepairConfig, (value) => value.toMap()),
      'controlPlaneNode':
          ?pulumi.Input.mapOptionalInputValue<
            VmwareControlPlaneNodeConfig,
            Map<String, dynamic>
          >(controlPlaneNode, (value) => value.toMap()),
      'dataplaneV2':
          ?pulumi.Input.mapOptionalInputValue<
            VmwareDataplaneV2Config,
            Map<String, dynamic>
          >(dataplaneV2, (value) => value.toMap()),
      'description': ?description,
      'disableBundledIngress': ?disableBundledIngress,
      'enableControlPlaneV2': ?enableControlPlaneV2,
      'etag': ?etag,
      'loadBalancer':
          ?pulumi.Input.mapOptionalInputValue<
            VmwareLoadBalancerConfig,
            Map<String, dynamic>
          >(loadBalancer, (value) => value.toMap()),
      'location': ?location,
      'name': ?name,
      'networkConfig':
          ?pulumi.Input.mapOptionalInputValue<
            VmwareNetworkConfig,
            Map<String, dynamic>
          >(networkConfig, (value) => value.toMap()),
      'onPremVersion': onPremVersion,
      'project': ?project,
      'storage':
          ?pulumi.Input.mapOptionalInputValue<
            VmwareStorageConfig,
            Map<String, dynamic>
          >(storage, (value) => value.toMap()),
      'upgradePolicy':
          ?pulumi.Input.mapOptionalInputValue<
            VmwareClusterUpgradePolicy,
            Map<String, dynamic>
          >(upgradePolicy, (value) => value.toMap()),
      'vcenter':
          ?pulumi.Input.mapOptionalInputValue<
            VmwareVCenterConfig,
            Map<String, dynamic>
          >(vcenter, (value) => value.toMap()),
      'vmTrackingEnabled': ?vmTrackingEnabled,
      'vmwareClusterId': ?vmwareClusterId,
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
      antiAffinityGroups: pulumi.decodeOptionalObjectInput(
        map['antiAffinityGroups'],
        VmwareAAGConfig.fromMap,
      ),
      authorization: pulumi.decodeOptionalObjectInput(
        map['authorization'],
        Authorization.fromMap,
      ),
      autoRepairConfig: pulumi.decodeOptionalObjectInput(
        map['autoRepairConfig'],
        VmwareAutoRepairConfig.fromMap,
      ),
      controlPlaneNode: pulumi.decodeOptionalObjectInput(
        map['controlPlaneNode'],
        VmwareControlPlaneNodeConfig.fromMap,
      ),
      dataplaneV2: pulumi.decodeOptionalObjectInput(
        map['dataplaneV2'],
        VmwareDataplaneV2Config.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      disableBundledIngress: pulumi.decodeOptionalInput(
        map['disableBundledIngress'],
        pulumi.decodeBool,
      ),
      enableControlPlaneV2: pulumi.decodeOptionalInput(
        map['enableControlPlaneV2'],
        pulumi.decodeBool,
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      loadBalancer: pulumi.decodeOptionalObjectInput(
        map['loadBalancer'],
        VmwareLoadBalancerConfig.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkConfig: pulumi.decodeOptionalObjectInput(
        map['networkConfig'],
        VmwareNetworkConfig.fromMap,
      ),
      onPremVersion: pulumi.decodeInput(
        map['onPremVersion'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      storage: pulumi.decodeOptionalObjectInput(
        map['storage'],
        VmwareStorageConfig.fromMap,
      ),
      upgradePolicy: pulumi.decodeOptionalObjectInput(
        map['upgradePolicy'],
        VmwareClusterUpgradePolicy.fromMap,
      ),
      vcenter: pulumi.decodeOptionalObjectInput(
        map['vcenter'],
        VmwareVCenterConfig.fromMap,
      ),
      vmTrackingEnabled: pulumi.decodeOptionalInput(
        map['vmTrackingEnabled'],
        pulumi.decodeBool,
      ),
      vmwareClusterId: pulumi.decodeOptionalInput(
        map['vmwareClusterId'],
        pulumi.decodeString,
      ),
    );
  }
}
