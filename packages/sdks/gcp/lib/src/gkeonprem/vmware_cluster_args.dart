// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vmware_cluster_anti_affinity_groups.dart';
import 'vmware_cluster_authorization.dart';
import 'vmware_cluster_auto_repair_config.dart';
import 'vmware_cluster_control_plane_node.dart';
import 'vmware_cluster_dataplane_v2.dart';
import 'vmware_cluster_load_balancer.dart';
import 'vmware_cluster_network_config.dart';
import 'vmware_cluster_storage.dart';
import 'vmware_cluster_upgrade_policy.dart';
import 'vmware_cluster_vcenter.dart';

/// {@template pulumi_gkeonprem_v_mware_cluster_vmware_cluster_args_doc}
/// The set of arguments for VMwareCluster.
/// {@endtemplate}
/// {@macro pulumi_gkeonprem_v_mware_cluster_vmware_cluster_args_doc}
class const VMwareClusterArgs({
  /// The admin cluster this VMware User Cluster belongs to.
  /// This is the full resource name of the admin cluster's hub membership.
  /// In the future, references to other resource types might be allowed if
  /// admin clusters are modeled as their own resources.
  required final pulumi.Input<String> adminClusterMembership,

  /// Annotations on the VMware User Cluster.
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

  /// AAGConfig specifies whether to spread VMware User Cluster nodes across at
  /// least three physical hosts in the datacenter.
  /// Structure is documented below.
  final pulumi.Input<VMwareClusterAntiAffinityGroups?>? antiAffinityGroups,

  /// RBAC policy that will be applied and managed by GKE On-Prem.
  /// Structure is documented below.
  final pulumi.Input<VMwareClusterAuthorization?>? authorization,

  /// Configuration for auto repairing.
  /// Structure is documented below.
  final pulumi.Input<VMwareClusterAutoRepairConfig?>? autoRepairConfig,

  /// VMware User Cluster control plane nodes must have either 1 or 3 replicas.
  /// Structure is documented below.
  required final pulumi.Input<VMwareClusterControlPlaneNode> controlPlaneNode,

  /// VmwareDataplaneV2Config specifies configuration for Dataplane V2.
  /// Structure is documented below.
  final pulumi.Input<VMwareClusterDataplaneV2?>? dataplaneV2,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// A human readable description of this VMware User Cluster.
  final pulumi.Input<String?>? description,

  /// Disable bundled ingress.
  final pulumi.Input<bool?>? disableBundledIngress,

  /// Enable advanced cluster. Default to false.
  final pulumi.Input<bool?>? enableAdvancedCluster,

  /// Enable control plane V2. Default to false.
  final pulumi.Input<bool?>? enableControlPlaneV2,

  /// Load Balancer configuration.
  /// Structure is documented below.
  final pulumi.Input<VMwareClusterLoadBalancer?>? loadBalancer,

  /// The location of the resource.
  required final pulumi.Input<String> location,

  /// The VMware cluster name.
  final pulumi.Input<String?>? name,

  /// The VMware User Cluster network configuration.
  /// Structure is documented below.
  final pulumi.Input<VMwareClusterNetworkConfig?>? networkConfig,

  /// The Anthos clusters on the VMware version for your user cluster.
  required final pulumi.Input<String> onPremVersion,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// A list of validations to skip during preflight checks.
  /// Each value may be one of: `VALIDATION_SKIP_UNSPECIFIED`, `ALL`, `WORKSTATION`, `CONFIG`, `DOCKER`, `INFRA`, `LOAD_BALANCER`, `VIPS`, `NODE_IPS`, `DNS`, `TOD`, `NET_CONFIG`, `STORAGE_DRIVER`, `PROXY`, `INTERNET`, `GCP`, `GKEHUB`, `RESERVED_IPS`, `STACKDRIVER`, `NODEPOOL_AUTOSCALING`, `OS_IMAGES`, `CLUSTER_VERSION`, `CLUSTER_HEALTH`, `WINDOWS`, `HSM_SECRET_ENCRYPTION`, `BACKUP_ADMIN`, `CONNECTIVITY`, `CLUSTER_SECRETS_CONFIG`, `CSI_WORKLOAD`, `VSPHERE_VERSION`, `MIGRATION`.
  final pulumi.Input<List<String>?>? skipValidations,

  /// Storage configuration.
  /// Structure is documented below.
  final pulumi.Input<VMwareClusterStorage?>? storage,

  /// Specifies upgrade policy for the cluster.
  /// Structure is documented below.
  final pulumi.Input<VMwareClusterUpgradePolicy?>? upgradePolicy,

  /// VmwareVCenterConfig specifies vCenter config for the user cluster.
  /// Inherited from the admin cluster.
  /// Structure is documented below.
  final pulumi.Input<VMwareClusterVcenter?>? vcenter,

  /// Enable VM tracking.
  final pulumi.Input<bool?>? vmTrackingEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminClusterMembership': adminClusterMembership,
      'annotations': ?annotations,
      'antiAffinityGroups':
          ?pulumi.Input.mapOptionalInputValue<
            VMwareClusterAntiAffinityGroups,
            Map<String, dynamic>
          >(antiAffinityGroups, (value) => value.toMap()),
      'authorization':
          ?pulumi.Input.mapOptionalInputValue<
            VMwareClusterAuthorization,
            Map<String, dynamic>
          >(authorization, (value) => value.toMap()),
      'autoRepairConfig':
          ?pulumi.Input.mapOptionalInputValue<
            VMwareClusterAutoRepairConfig,
            Map<String, dynamic>
          >(autoRepairConfig, (value) => value.toMap()),
      'controlPlaneNode':
          pulumi.Input.mapInputValue<
            VMwareClusterControlPlaneNode,
            Map<String, dynamic>
          >(controlPlaneNode, (value) => value.toMap()),
      'dataplaneV2':
          ?pulumi.Input.mapOptionalInputValue<
            VMwareClusterDataplaneV2,
            Map<String, dynamic>
          >(dataplaneV2, (value) => value.toMap()),
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'disableBundledIngress': ?disableBundledIngress,
      'enableAdvancedCluster': ?enableAdvancedCluster,
      'enableControlPlaneV2': ?enableControlPlaneV2,
      'loadBalancer':
          ?pulumi.Input.mapOptionalInputValue<
            VMwareClusterLoadBalancer,
            Map<String, dynamic>
          >(loadBalancer, (value) => value.toMap()),
      'location': location,
      'name': ?name,
      'networkConfig':
          ?pulumi.Input.mapOptionalInputValue<
            VMwareClusterNetworkConfig,
            Map<String, dynamic>
          >(networkConfig, (value) => value.toMap()),
      'onPremVersion': onPremVersion,
      'project': ?project,
      'skipValidations': ?skipValidations,
      'storage':
          ?pulumi.Input.mapOptionalInputValue<
            VMwareClusterStorage,
            Map<String, dynamic>
          >(storage, (value) => value.toMap()),
      'upgradePolicy':
          ?pulumi.Input.mapOptionalInputValue<
            VMwareClusterUpgradePolicy,
            Map<String, dynamic>
          >(upgradePolicy, (value) => value.toMap()),
      'vcenter':
          ?pulumi.Input.mapOptionalInputValue<
            VMwareClusterVcenter,
            Map<String, dynamic>
          >(vcenter, (value) => value.toMap()),
      'vmTrackingEnabled': ?vmTrackingEnabled,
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
        VMwareClusterAntiAffinityGroups.fromMap,
      ),
      authorization: pulumi.decodeOptionalObjectInput(
        map['authorization'],
        VMwareClusterAuthorization.fromMap,
      ),
      autoRepairConfig: pulumi.decodeOptionalObjectInput(
        map['autoRepairConfig'],
        VMwareClusterAutoRepairConfig.fromMap,
      ),
      controlPlaneNode: pulumi.decodeObjectInput(
        map['controlPlaneNode'],
        VMwareClusterControlPlaneNode.fromMap,
      ),
      dataplaneV2: pulumi.decodeOptionalObjectInput(
        map['dataplaneV2'],
        VMwareClusterDataplaneV2.fromMap,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      disableBundledIngress: pulumi.decodeOptionalInput(
        map['disableBundledIngress'],
        pulumi.decodeBool,
      ),
      enableAdvancedCluster: pulumi.decodeOptionalInput(
        map['enableAdvancedCluster'],
        pulumi.decodeBool,
      ),
      enableControlPlaneV2: pulumi.decodeOptionalInput(
        map['enableControlPlaneV2'],
        pulumi.decodeBool,
      ),
      loadBalancer: pulumi.decodeOptionalObjectInput(
        map['loadBalancer'],
        VMwareClusterLoadBalancer.fromMap,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkConfig: pulumi.decodeOptionalObjectInput(
        map['networkConfig'],
        VMwareClusterNetworkConfig.fromMap,
      ),
      onPremVersion: pulumi.decodeInput(
        map['onPremVersion'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      skipValidations: pulumi.decodeOptionalInput(
        map['skipValidations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      storage: pulumi.decodeOptionalObjectInput(
        map['storage'],
        VMwareClusterStorage.fromMap,
      ),
      upgradePolicy: pulumi.decodeOptionalObjectInput(
        map['upgradePolicy'],
        VMwareClusterUpgradePolicy.fromMap,
      ),
      vcenter: pulumi.decodeOptionalObjectInput(
        map['vcenter'],
        VMwareClusterVcenter.fromMap,
      ),
      vmTrackingEnabled: pulumi.decodeOptionalInput(
        map['vmTrackingEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
