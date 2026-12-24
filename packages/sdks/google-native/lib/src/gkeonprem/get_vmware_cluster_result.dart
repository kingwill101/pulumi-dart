// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'authorization_response.dart';
import 'fleet_response.dart';
import 'resource_status_response.dart';
import 'validation_check_response.dart';
import 'vmware_aagconfig_response.dart';
import 'vmware_auto_repair_config_response.dart';
import 'vmware_cluster_upgrade_policy_response.dart';
import 'vmware_control_plane_node_config_response.dart';
import 'vmware_dataplane_v2_config_response.dart';
import 'vmware_load_balancer_config_response.dart';
import 'vmware_network_config_response.dart';
import 'vmware_storage_config_response.dart';
import 'vmware_vcenter_config_response.dart';

/// Result data returned by getVmwareCluster.
class const GetVmwareClusterResult({
  /// The admin cluster this VMware user cluster belongs to. This is the full resource name of the admin cluster's fleet membership. In the future, references to other resource types might be allowed if admin clusters are modeled as their own resources.
  final String? adminClusterMembership,

  /// The resource name of the VMware admin cluster hosting this user cluster.
  final String? adminClusterName,

  /// Annotations on the VMware user cluster. This field has the same restrictions as Kubernetes annotations. The total size of all keys and values combined is limited to 256k. Key can have 2 segments: prefix (optional) and name (required), separated by a slash (/). Prefix must be a DNS subdomain. Name must be 63 characters or less, begin and end with alphanumerics, with dashes (-), underscores (_), dots (.), and alphanumerics between.
  final Map<String, String>? annotations,

  /// AAGConfig specifies whether to spread VMware user cluster nodes across at least three physical hosts in the datacenter.
  final VmwareAAGConfigResponse? antiAffinityGroups,

  /// RBAC policy that will be applied and managed by the Anthos On-Prem API.
  final AuthorizationResponse? authorization,

  /// Configuration for auto repairing.
  final VmwareAutoRepairConfigResponse? autoRepairConfig,

  /// VMware user cluster control plane nodes must have either 1 or 3 replicas.
  final VmwareControlPlaneNodeConfigResponse? controlPlaneNode,

  /// The time at which VMware user cluster was created.
  final String? createTime,

  /// VmwareDataplaneV2Config specifies configuration for Dataplane V2.
  final VmwareDataplaneV2ConfigResponse? dataplaneV2,

  /// The time at which VMware user cluster was deleted.
  final String? deleteTime,

  /// A human readable description of this VMware user cluster.
  final String? description,

  /// Disable bundled ingress.
  final bool? disableBundledIngress,

  /// Enable control plane V2. Default to false.
  final bool? enableControlPlaneV2,

  /// The DNS name of VMware user cluster's API server.
  final String? endpoint,

  /// This checksum is computed by the server based on the value of other fields, and may be sent on update and delete requests to ensure the client has an up-to-date value before proceeding. Allows clients to perform consistent read-modify-writes through optimistic concurrency control.
  final String? etag,

  /// Fleet configuration for the cluster.
  final FleetResponse? fleet,

  /// Load balancer configuration.
  final VmwareLoadBalancerConfigResponse? loadBalancer,

  /// The object name of the VMware OnPremUserCluster custom resource on the associated admin cluster. This field is used to support conflicting names when enrolling existing clusters to the API. When used as a part of cluster enrollment, this field will differ from the ID in the resource name. For new clusters, this field will match the user provided cluster name and be visible in the last component of the resource name. It is not modifiable. All users should use this name to access their cluster using gkectl or kubectl and should expect to see the local name when viewing admin cluster controller logs.
  final String? localName,

  /// Immutable. The VMware user cluster resource name.
  final String? name,

  /// The VMware user cluster network configuration.
  final VmwareNetworkConfigResponse? networkConfig,

  /// The Anthos clusters on the VMware version for your user cluster.
  final String? onPremVersion,

  /// If set, there are currently changes in flight to the VMware user cluster.
  final bool? reconciling,

  /// The current state of VMware user cluster.
  final String? state,

  /// ResourceStatus representing detailed cluster state.
  final ResourceStatusResponse? status,

  /// Storage configuration.
  final VmwareStorageConfigResponse? storage,

  /// The unique identifier of the VMware user cluster.
  final String? uid,

  /// The time at which VMware user cluster was last updated.
  final String? updateTime,

  /// Specifies upgrade policy for the cluster.
  final VmwareClusterUpgradePolicyResponse? upgradePolicy,

  /// ValidationCheck represents the result of the preflight check job.
  final ValidationCheckResponse? validationCheck,

  /// VmwareVCenterConfig specifies vCenter config for the user cluster. If unspecified, it is inherited from the admin cluster.
  final VmwareVCenterConfigResponse? vcenter,

  /// Enable VM tracking.
  final bool? vmTrackingEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminClusterMembership': ?adminClusterMembership,
      'adminClusterName': ?adminClusterName,
      'annotations': ?annotations,
      'antiAffinityGroups': ?antiAffinityGroups?.toMap(),
      'authorization': ?authorization?.toMap(),
      'autoRepairConfig': ?autoRepairConfig?.toMap(),
      'controlPlaneNode': ?controlPlaneNode?.toMap(),
      'createTime': ?createTime,
      'dataplaneV2': ?dataplaneV2?.toMap(),
      'deleteTime': ?deleteTime,
      'description': ?description,
      'disableBundledIngress': ?disableBundledIngress,
      'enableControlPlaneV2': ?enableControlPlaneV2,
      'endpoint': ?endpoint,
      'etag': ?etag,
      'fleet': ?fleet?.toMap(),
      'loadBalancer': ?loadBalancer?.toMap(),
      'localName': ?localName,
      'name': ?name,
      'networkConfig': ?networkConfig?.toMap(),
      'onPremVersion': ?onPremVersion,
      'reconciling': ?reconciling,
      'state': ?state,
      'status': ?status?.toMap(),
      'storage': ?storage?.toMap(),
      'uid': ?uid,
      'updateTime': ?updateTime,
      'upgradePolicy': ?upgradePolicy?.toMap(),
      'validationCheck': ?validationCheck?.toMap(),
      'vcenter': ?vcenter?.toMap(),
      'vmTrackingEnabled': ?vmTrackingEnabled,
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
      antiAffinityGroups: pulumi.decodeNullableObject(
        map['antiAffinityGroups'],
        VmwareAAGConfigResponse.fromMap,
      ),
      authorization: pulumi.decodeNullableObject(
        map['authorization'],
        AuthorizationResponse.fromMap,
      ),
      autoRepairConfig: pulumi.decodeNullableObject(
        map['autoRepairConfig'],
        VmwareAutoRepairConfigResponse.fromMap,
      ),
      controlPlaneNode: pulumi.decodeNullableObject(
        map['controlPlaneNode'],
        VmwareControlPlaneNodeConfigResponse.fromMap,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      dataplaneV2: pulumi.decodeNullableObject(
        map['dataplaneV2'],
        VmwareDataplaneV2ConfigResponse.fromMap,
      ),
      deleteTime: pulumi.decodeOptional(map['deleteTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      disableBundledIngress: pulumi.decodeOptional(
        map['disableBundledIngress'],
        pulumi.decodeBool,
      ),
      enableControlPlaneV2: pulumi.decodeOptional(
        map['enableControlPlaneV2'],
        pulumi.decodeBool,
      ),
      endpoint: pulumi.decodeOptional(map['endpoint'], pulumi.decodeString),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      fleet: pulumi.decodeNullableObject(map['fleet'], FleetResponse.fromMap),
      loadBalancer: pulumi.decodeNullableObject(
        map['loadBalancer'],
        VmwareLoadBalancerConfigResponse.fromMap,
      ),
      localName: pulumi.decodeOptional(map['localName'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkConfig: pulumi.decodeNullableObject(
        map['networkConfig'],
        VmwareNetworkConfigResponse.fromMap,
      ),
      onPremVersion: pulumi.decodeOptional(
        map['onPremVersion'],
        pulumi.decodeString,
      ),
      reconciling: pulumi.decodeOptional(map['reconciling'], pulumi.decodeBool),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      status: pulumi.decodeNullableObject(
        map['status'],
        ResourceStatusResponse.fromMap,
      ),
      storage: pulumi.decodeNullableObject(
        map['storage'],
        VmwareStorageConfigResponse.fromMap,
      ),
      uid: pulumi.decodeOptional(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
      upgradePolicy: pulumi.decodeNullableObject(
        map['upgradePolicy'],
        VmwareClusterUpgradePolicyResponse.fromMap,
      ),
      validationCheck: pulumi.decodeNullableObject(
        map['validationCheck'],
        ValidationCheckResponse.fromMap,
      ),
      vcenter: pulumi.decodeNullableObject(
        map['vcenter'],
        VmwareVCenterConfigResponse.fromMap,
      ),
      vmTrackingEnabled: pulumi.decodeOptional(
        map['vmTrackingEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
