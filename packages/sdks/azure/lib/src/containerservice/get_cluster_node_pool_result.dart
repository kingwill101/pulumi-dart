// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_node_pool_upgrade_setting.dart';

/// Result data returned by getClusterNodePool.
class const GetClusterNodePoolResult({
  /// Does this Node Pool have Auto-Scaling enabled?
  final bool? autoScalingEnabled,

  /// The eviction policy used for Virtual Machines in the Virtual Machine Scale Set, when `priority` is set to `Spot`.
  final String? evictionPolicy,
  final String? gpuDriver,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? kubernetesClusterName,

  /// The maximum number of Nodes allowed when auto-scaling is enabled.
  final int? maxCount,

  /// The maximum number of Pods allowed on each Node in this Node Pool.
  final int? maxPods,

  /// The minimum number of Nodes allowed when auto-scaling is enabled.
  final int? minCount,

  /// The Mode for this Node Pool, specifying how these Nodes should be used (for either System or User resources).
  final String? mode,
  final String? name,

  /// The current number of Nodes in the Node Pool.
  final int? nodeCount,

  /// The current node image version running on this Node Pool.
  final String? nodeImageVersion,

  /// A map of Kubernetes Labels applied to each Node in this Node Pool.
  final Map<String, String>? nodeLabels,

  /// Do nodes in this Node Pool have a Public IP Address?
  final bool? nodePublicIpEnabled,

  /// Resource ID for the Public IP Addresses Prefix for the nodes in this Agent Pool.
  final String? nodePublicIpPrefixId,

  /// A map of Kubernetes Taints applied to each Node in this Node Pool.
  final List<String>? nodeTaints,

  /// The version of Kubernetes configured on each Node in this Node Pool.
  final String? orchestratorVersion,

  /// The size of the OS Disk on each Node in this Node Pool.
  final int? osDiskSizeGb,

  /// The type of the OS Disk on each Node in this Node Pool.
  final String? osDiskType,

  /// The operating system used on each Node in this Node Pool.
  final String? osType,

  /// The priority of the Virtual Machines in the Virtual Machine Scale Set backing this Node Pool.
  final String? priority,

  /// The ID of the Proximity Placement Group where the Virtual Machine Scale Set backing this Node Pool will be placed.
  final String? proximityPlacementGroupId,
  final String? resourceGroupName,

  /// The maximum price being paid for Virtual Machines in this Scale Set. `-1` means the current on-demand price for a Virtual Machine.
  final double? spotMaxPrice,

  /// A mapping of tags assigned to the Kubernetes Cluster Node Pool.
  final Map<String, String>? tags,

  /// A `upgradeSettings` block as documented below.
  final List<GetClusterNodePoolUpgradeSetting>? upgradeSettings,

  /// The size of the Virtual Machines used in the Virtual Machine Scale Set backing this Node Pool.
  final String? vmSize,

  /// The ID of the Subnet in which this Node Pool exists.
  final String? vnetSubnetId,

  /// A list of the Availability Zones where the Nodes in this Node Pool exist.
  final List<String>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoScalingEnabled': ?autoScalingEnabled,
      'evictionPolicy': ?evictionPolicy,
      'gpuDriver': ?gpuDriver,
      'id': ?id,
      'kubernetesClusterName': ?kubernetesClusterName,
      'maxCount': ?maxCount,
      'maxPods': ?maxPods,
      'minCount': ?minCount,
      'mode': ?mode,
      'name': ?name,
      'nodeCount': ?nodeCount,
      'nodeImageVersion': ?nodeImageVersion,
      'nodeLabels': ?nodeLabels,
      'nodePublicIpEnabled': ?nodePublicIpEnabled,
      'nodePublicIpPrefixId': ?nodePublicIpPrefixId,
      'nodeTaints': ?nodeTaints,
      'orchestratorVersion': ?orchestratorVersion,
      'osDiskSizeGb': ?osDiskSizeGb,
      'osDiskType': ?osDiskType,
      'osType': ?osType,
      'priority': ?priority,
      'proximityPlacementGroupId': ?proximityPlacementGroupId,
      'resourceGroupName': ?resourceGroupName,
      'spotMaxPrice': ?spotMaxPrice,
      'tags': ?tags,
      'upgradeSettings': ?switch (upgradeSettings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterNodePoolUpgradeSetting,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'vmSize': ?vmSize,
      'vnetSubnetId': ?vnetSubnetId,
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoScalingEnabled: pulumi.decodeOptional(
        map['autoScalingEnabled'],
        pulumi.decodeBool,
      ),
      evictionPolicy: pulumi.decodeOptional(
        map['evictionPolicy'],
        pulumi.decodeString,
      ),
      gpuDriver: pulumi.decodeOptional(map['gpuDriver'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kubernetesClusterName: pulumi.decodeOptional(
        map['kubernetesClusterName'],
        pulumi.decodeString,
      ),
      maxCount: pulumi.decodeOptional(map['maxCount'], pulumi.decodeInt),
      maxPods: pulumi.decodeOptional(map['maxPods'], pulumi.decodeInt),
      minCount: pulumi.decodeOptional(map['minCount'], pulumi.decodeInt),
      mode: pulumi.decodeOptional(map['mode'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      nodeCount: pulumi.decodeOptional(map['nodeCount'], pulumi.decodeInt),
      nodeImageVersion: pulumi.decodeOptional(
        map['nodeImageVersion'],
        pulumi.decodeString,
      ),
      nodeLabels: pulumi.decodeOptional(
        map['nodeLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      nodePublicIpEnabled: pulumi.decodeOptional(
        map['nodePublicIpEnabled'],
        pulumi.decodeBool,
      ),
      nodePublicIpPrefixId: pulumi.decodeOptional(
        map['nodePublicIpPrefixId'],
        pulumi.decodeString,
      ),
      nodeTaints: pulumi.decodeOptional(
        map['nodeTaints'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      orchestratorVersion: pulumi.decodeOptional(
        map['orchestratorVersion'],
        pulumi.decodeString,
      ),
      osDiskSizeGb: pulumi.decodeOptional(
        map['osDiskSizeGb'],
        pulumi.decodeInt,
      ),
      osDiskType: pulumi.decodeOptional(map['osDiskType'], pulumi.decodeString),
      osType: pulumi.decodeOptional(map['osType'], pulumi.decodeString),
      priority: pulumi.decodeOptional(map['priority'], pulumi.decodeString),
      proximityPlacementGroupId: pulumi.decodeOptional(
        map['proximityPlacementGroupId'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      spotMaxPrice: pulumi.decodeOptional(
        map['spotMaxPrice'],
        pulumi.decodeNumber,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      upgradeSettings: pulumi.decodeOptional(
        map['upgradeSettings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodePoolUpgradeSetting.fromMap,
        ),
      ),
      vmSize: pulumi.decodeOptional(map['vmSize'], pulumi.decodeString),
      vnetSubnetId: pulumi.decodeOptional(
        map['vnetSubnetId'],
        pulumi.decodeString,
      ),
      zones: pulumi.decodeOptional(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
