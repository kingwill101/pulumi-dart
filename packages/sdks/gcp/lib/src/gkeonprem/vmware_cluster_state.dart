// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vmware_cluster_anti_affinity_groups.dart';
import 'vmware_cluster_authorization.dart';
import 'vmware_cluster_auto_repair_config.dart';
import 'vmware_cluster_control_plane_node.dart';
import 'vmware_cluster_dataplane_v2.dart';
import 'vmware_cluster_fleet.dart';
import 'vmware_cluster_load_balancer.dart';
import 'vmware_cluster_network_config.dart';
import 'vmware_cluster_status.dart';
import 'vmware_cluster_storage.dart';
import 'vmware_cluster_upgrade_policy.dart';
import 'vmware_cluster_validation_check.dart';
import 'vmware_cluster_vcenter.dart';

/// Input properties used for looking up and filtering VMwareCluster resources.
class const VMwareClusterState({
  /// The admin cluster this VMware User Cluster belongs to.
  /// This is the full resource name of the admin cluster's hub membership.
  /// In the future, references to other resource types might be allowed if
  /// admin clusters are modeled as their own resources.
  final pulumi.Input<String?>? adminClusterMembership,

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
  final pulumi.Input<VMwareClusterControlPlaneNode?>? controlPlaneNode,

  /// The time at which VMware User Cluster was created.
  final pulumi.Input<String?>? createTime,

  /// VmwareDataplaneV2Config specifies configuration for Dataplane V2.
  /// Structure is documented below.
  final pulumi.Input<VMwareClusterDataplaneV2?>? dataplaneV2,

  /// The time at which VMware User Cluster was deleted.
  final pulumi.Input<String?>? deleteTime,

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

  /// All of annotations (key/value pairs) present on the resource in GCP, including the annotations configured through Terraform, other clients and services.
  final pulumi.Input<Map<String, String>?>? effectiveAnnotations,

  /// Enable advanced cluster. Default to false.
  final pulumi.Input<bool?>? enableAdvancedCluster,

  /// Enable control plane V2. Default to false.
  final pulumi.Input<bool?>? enableControlPlaneV2,

  /// The DNS name of VMware User Cluster's API server.
  final pulumi.Input<String?>? endpoint,

  /// This checksum is computed by the server based on the value of other
  /// fields, and may be sent on update and delete requests to ensure the
  /// client has an up-to-date value before proceeding.
  /// Allows clients to perform consistent read-modify-writes
  /// through optimistic concurrency control.
  final pulumi.Input<String?>? etag,

  /// Fleet configuration for the cluster.
  /// Structure is documented below.
  final pulumi.Input<List<VMwareClusterFleet>?>? fleets,

  /// Load Balancer configuration.
  /// Structure is documented below.
  final pulumi.Input<VMwareClusterLoadBalancer?>? loadBalancer,

  /// The object name of the VMware OnPremUserCluster custom resource on the
  /// associated admin cluster. This field is used to support conflicting
  /// names when enrolling existing clusters to the API. When used as a part of
  /// cluster enrollment, this field will differ from the ID in the resource
  /// name. For new clusters, this field will match the user provided cluster ID
  /// and be visible in the last component of the resource name. It is not
  /// modifiable.
  /// All users should use this name to access their cluster using gkectl or
  /// kubectl and should expect to see the local name when viewing admin
  /// cluster controller logs.
  final pulumi.Input<String?>? localName,

  /// The location of the resource.
  final pulumi.Input<String?>? location,

  /// The VMware cluster name.
  final pulumi.Input<String?>? name,

  /// The VMware User Cluster network configuration.
  /// Structure is documented below.
  final pulumi.Input<VMwareClusterNetworkConfig?>? networkConfig,

  /// The Anthos clusters on the VMware version for your user cluster.
  final pulumi.Input<String?>? onPremVersion,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// If set, there are currently changes in flight to the VMware User Cluster.
  final pulumi.Input<bool?>? reconciling,

  /// A list of validations to skip during preflight checks.
  /// Each value may be one of: `VALIDATION_SKIP_UNSPECIFIED`, `ALL`, `WORKSTATION`, `CONFIG`, `DOCKER`, `INFRA`, `LOAD_BALANCER`, `VIPS`, `NODE_IPS`, `DNS`, `TOD`, `NET_CONFIG`, `STORAGE_DRIVER`, `PROXY`, `INTERNET`, `GCP`, `GKEHUB`, `RESERVED_IPS`, `STACKDRIVER`, `NODEPOOL_AUTOSCALING`, `OS_IMAGES`, `CLUSTER_VERSION`, `CLUSTER_HEALTH`, `WINDOWS`, `HSM_SECRET_ENCRYPTION`, `BACKUP_ADMIN`, `CONNECTIVITY`, `CLUSTER_SECRETS_CONFIG`, `CSI_WORKLOAD`, `VSPHERE_VERSION`, `MIGRATION`.
  final pulumi.Input<List<String>?>? skipValidations,

  /// (Output)
  /// The lifecycle state of the condition.
  final pulumi.Input<String?>? state,

  /// (Output)
  /// Specifies the detailed validation check status
  /// Structure is documented below.
  final pulumi.Input<List<VMwareClusterStatus>?>? statuses,

  /// Storage configuration.
  /// Structure is documented below.
  final pulumi.Input<VMwareClusterStorage?>? storage,

  /// The unique identifier of the VMware User Cluster.
  final pulumi.Input<String?>? uid,

  /// The time at which VMware User Cluster was last updated.
  final pulumi.Input<String?>? updateTime,

  /// Specifies upgrade policy for the cluster.
  /// Structure is documented below.
  final pulumi.Input<VMwareClusterUpgradePolicy?>? upgradePolicy,

  /// ValidationCheck represents the result of the preflight check job.
  /// Structure is documented below.
  final pulumi.Input<List<VMwareClusterValidationCheck>?>? validationChecks,

  /// VmwareVCenterConfig specifies vCenter config for the user cluster.
  /// Inherited from the admin cluster.
  /// Structure is documented below.
  final pulumi.Input<VMwareClusterVcenter?>? vcenter,

  /// Enable VM tracking.
  final pulumi.Input<bool?>? vmTrackingEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminClusterMembership': ?adminClusterMembership,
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
          ?pulumi.Input.mapOptionalInputValue<
            VMwareClusterControlPlaneNode,
            Map<String, dynamic>
          >(controlPlaneNode, (value) => value.toMap()),
      'createTime': ?createTime,
      'dataplaneV2':
          ?pulumi.Input.mapOptionalInputValue<
            VMwareClusterDataplaneV2,
            Map<String, dynamic>
          >(dataplaneV2, (value) => value.toMap()),
      'deleteTime': ?deleteTime,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'disableBundledIngress': ?disableBundledIngress,
      'effectiveAnnotations': ?effectiveAnnotations,
      'enableAdvancedCluster': ?enableAdvancedCluster,
      'enableControlPlaneV2': ?enableControlPlaneV2,
      'endpoint': ?endpoint,
      'etag': ?etag,
      'fleets':
          ?pulumi.Input.mapOptionalInputValue<
            List<VMwareClusterFleet>,
            List<Map<String, dynamic>>
          >(
            fleets,
            (value) =>
                pulumi.Input.encodeList<
                  VMwareClusterFleet,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'loadBalancer':
          ?pulumi.Input.mapOptionalInputValue<
            VMwareClusterLoadBalancer,
            Map<String, dynamic>
          >(loadBalancer, (value) => value.toMap()),
      'localName': ?localName,
      'location': ?location,
      'name': ?name,
      'networkConfig':
          ?pulumi.Input.mapOptionalInputValue<
            VMwareClusterNetworkConfig,
            Map<String, dynamic>
          >(networkConfig, (value) => value.toMap()),
      'onPremVersion': ?onPremVersion,
      'project': ?project,
      'reconciling': ?reconciling,
      'skipValidations': ?skipValidations,
      'state': ?state,
      'statuses':
          ?pulumi.Input.mapOptionalInputValue<
            List<VMwareClusterStatus>,
            List<Map<String, dynamic>>
          >(
            statuses,
            (value) =>
                pulumi.Input.encodeList<
                  VMwareClusterStatus,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'storage':
          ?pulumi.Input.mapOptionalInputValue<
            VMwareClusterStorage,
            Map<String, dynamic>
          >(storage, (value) => value.toMap()),
      'uid': ?uid,
      'updateTime': ?updateTime,
      'upgradePolicy':
          ?pulumi.Input.mapOptionalInputValue<
            VMwareClusterUpgradePolicy,
            Map<String, dynamic>
          >(upgradePolicy, (value) => value.toMap()),
      'validationChecks':
          ?pulumi.Input.mapOptionalInputValue<
            List<VMwareClusterValidationCheck>,
            List<Map<String, dynamic>>
          >(
            validationChecks,
            (value) =>
                pulumi.Input.encodeList<
                  VMwareClusterValidationCheck,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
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
      adminClusterMembership: pulumi.decodeOptionalInput(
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
      controlPlaneNode: pulumi.decodeOptionalObjectInput(
        map['controlPlaneNode'],
        VMwareClusterControlPlaneNode.fromMap,
      ),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      dataplaneV2: pulumi.decodeOptionalObjectInput(
        map['dataplaneV2'],
        VMwareClusterDataplaneV2.fromMap,
      ),
      deleteTime: pulumi.decodeOptionalInput(
        map['deleteTime'],
        pulumi.decodeString,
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
      effectiveAnnotations: pulumi.decodeOptionalInput(
        map['effectiveAnnotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      enableAdvancedCluster: pulumi.decodeOptionalInput(
        map['enableAdvancedCluster'],
        pulumi.decodeBool,
      ),
      enableControlPlaneV2: pulumi.decodeOptionalInput(
        map['enableControlPlaneV2'],
        pulumi.decodeBool,
      ),
      endpoint: pulumi.decodeOptionalInput(
        map['endpoint'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      fleets: pulumi.decodeOptionalInput(
        map['fleets'],
        (value) => pulumi.decodeObjectList(value, VMwareClusterFleet.fromMap),
      ),
      loadBalancer: pulumi.decodeOptionalObjectInput(
        map['loadBalancer'],
        VMwareClusterLoadBalancer.fromMap,
      ),
      localName: pulumi.decodeOptionalInput(
        map['localName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkConfig: pulumi.decodeOptionalObjectInput(
        map['networkConfig'],
        VMwareClusterNetworkConfig.fromMap,
      ),
      onPremVersion: pulumi.decodeOptionalInput(
        map['onPremVersion'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      reconciling: pulumi.decodeOptionalInput(
        map['reconciling'],
        pulumi.decodeBool,
      ),
      skipValidations: pulumi.decodeOptionalInput(
        map['skipValidations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      statuses: pulumi.decodeOptionalInput(
        map['statuses'],
        (value) => pulumi.decodeObjectList(value, VMwareClusterStatus.fromMap),
      ),
      storage: pulumi.decodeOptionalObjectInput(
        map['storage'],
        VMwareClusterStorage.fromMap,
      ),
      uid: pulumi.decodeOptionalInput(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
      upgradePolicy: pulumi.decodeOptionalObjectInput(
        map['upgradePolicy'],
        VMwareClusterUpgradePolicy.fromMap,
      ),
      validationChecks: pulumi.decodeOptionalInput(
        map['validationChecks'],
        (value) => pulumi.decodeObjectList(
          value,
          VMwareClusterValidationCheck.fromMap,
        ),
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
