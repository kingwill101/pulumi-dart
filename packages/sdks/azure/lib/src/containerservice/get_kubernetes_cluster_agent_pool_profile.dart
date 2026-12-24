// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_kubernetes_cluster_agent_pool_profile_upgrade_setting.dart';

class const GetKubernetesClusterAgentPoolProfile({
  /// If the auto-scaler is enabled.
  required final pulumi.Input<bool> autoScalingEnabled,

  /// The number of Agents (VMs) in the Pool.
  required final pulumi.Input<int> count,

  /// Maximum number of nodes for auto-scaling
  required final pulumi.Input<int> maxCount,

  /// The maximum number of pods that can run on each agent.
  required final pulumi.Input<int> maxPods,

  /// Minimum number of nodes for auto-scaling
  required final pulumi.Input<int> minCount,

  /// The name of the managed Kubernetes Cluster.
  required final pulumi.Input<String> name,
  required final pulumi.Input<Map<String, String>> nodeLabels,

  /// If the Public IPs for the nodes in this Agent Pool are enabled.
  required final pulumi.Input<bool> nodePublicIpEnabled,

  /// Resource ID for the Public IP Addresses Prefix for the nodes in this Agent Pool.
  required final pulumi.Input<String> nodePublicIpPrefixId,
  required final pulumi.Input<List<String>> nodeTaints,

  /// Kubernetes version used for the Agents.
  required final pulumi.Input<String> orchestratorVersion,

  /// The size of the Agent VM's Operating System Disk in GB.
  required final pulumi.Input<int> osDiskSizeGb,

  /// The Operating System used for the Agents.
  required final pulumi.Input<String> osType,

  /// A mapping of tags to assign to the resource.
  required final pulumi.Input<Map<String, String>> tags,

  /// The type of Managed Service Identity that is configured on this Kubernetes Cluster.
  required final pulumi.Input<String> type,

  /// A `upgradeSettings` block as documented below.
  required final pulumi.Input<
    List<GetKubernetesClusterAgentPoolProfileUpgradeSetting>
  >
  upgradeSettings,

  /// The size of each VM in the Agent Pool (e.g. `Standard_F1`).
  required final pulumi.Input<String> vmSize,

  /// The ID of the Subnet where the Agents in the Pool are provisioned.
  required final pulumi.Input<String> vnetSubnetId,

  /// A list of Availability Zones in which this Kubernetes Cluster is located.
  required final pulumi.Input<List<String>> zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoScalingEnabled': autoScalingEnabled,
      'count': count,
      'maxCount': maxCount,
      'maxPods': maxPods,
      'minCount': minCount,
      'name': name,
      'nodeLabels': nodeLabels,
      'nodePublicIpEnabled': nodePublicIpEnabled,
      'nodePublicIpPrefixId': nodePublicIpPrefixId,
      'nodeTaints': nodeTaints,
      'orchestratorVersion': orchestratorVersion,
      'osDiskSizeGb': osDiskSizeGb,
      'osType': osType,
      'tags': tags,
      'type': type,
      'upgradeSettings':
          pulumi.Input.mapInputValue<
            List<GetKubernetesClusterAgentPoolProfileUpgradeSetting>,
            List<Map<String, dynamic>>
          >(
            upgradeSettings,
            (value) =>
                pulumi.Input.encodeList<
                  GetKubernetesClusterAgentPoolProfileUpgradeSetting,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vmSize': vmSize,
      'vnetSubnetId': vnetSubnetId,
      'zones': zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoScalingEnabled: pulumi.decodeInput(
        map['autoScalingEnabled'],
        pulumi.decodeBool,
      ),
      count: pulumi.decodeInput(map['count'], pulumi.decodeInt),
      maxCount: pulumi.decodeInput(map['maxCount'], pulumi.decodeInt),
      maxPods: pulumi.decodeInput(map['maxPods'], pulumi.decodeInt),
      minCount: pulumi.decodeInput(map['minCount'], pulumi.decodeInt),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      nodeLabels: pulumi.decodeInput(
        map['nodeLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      nodePublicIpEnabled: pulumi.decodeInput(
        map['nodePublicIpEnabled'],
        pulumi.decodeBool,
      ),
      nodePublicIpPrefixId: pulumi.decodeInput(
        map['nodePublicIpPrefixId'],
        pulumi.decodeString,
      ),
      nodeTaints: pulumi.decodeInput(
        map['nodeTaints'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      orchestratorVersion: pulumi.decodeInput(
        map['orchestratorVersion'],
        pulumi.decodeString,
      ),
      osDiskSizeGb: pulumi.decodeInput(map['osDiskSizeGb'], pulumi.decodeInt),
      osType: pulumi.decodeInput(map['osType'], pulumi.decodeString),
      tags: pulumi.decodeInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      upgradeSettings: pulumi.decodeInput(
        map['upgradeSettings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetKubernetesClusterAgentPoolProfileUpgradeSetting.fromMap,
        ),
      ),
      vmSize: pulumi.decodeInput(map['vmSize'], pulumi.decodeString),
      vnetSubnetId: pulumi.decodeInput(
        map['vnetSubnetId'],
        pulumi.decodeString,
      ),
      zones: pulumi.decodeInput(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
