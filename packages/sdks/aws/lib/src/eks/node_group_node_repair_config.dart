// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'node_group_node_repair_config_node_repair_config_override.dart';

class const NodeGroupNodeRepairConfig({
  /// Specifies whether to enable node auto repair for the node group. Node auto repair is disabled by default. Defaults to `false`.
  final pulumi.Input<bool?>? enabled,

  /// Maximum number of nodes that can be repaired concurrently or in parallel, expressed as a count of unhealthy nodes. Conflicts with `maxParallelNodesRepairedPercentage`.
  final pulumi.Input<int?>? maxParallelNodesRepairedCount,

  /// Maximum number of nodes that can be repaired concurrently or in parallel, expressed as a percentage of unhealthy nodes. Conflicts with `maxParallelNodesRepairedCount`.
  final pulumi.Input<int?>? maxParallelNodesRepairedPercentage,

  /// Count threshold of unhealthy nodes, above which node auto repair actions will stop. Conflicts with `maxUnhealthyNodeThresholdPercentage`.
  final pulumi.Input<int?>? maxUnhealthyNodeThresholdCount,

  /// Percentage threshold of unhealthy nodes, above which node auto repair actions will stop. Conflicts with `maxUnhealthyNodeThresholdCount`.
  final pulumi.Input<int?>? maxUnhealthyNodeThresholdPercentage,

  /// Granular overrides for specific repair actions. See `nodeRepairConfigOverrides` below for details.
  final pulumi.Input<List<NodeGroupNodeRepairConfigNodeRepairConfigOverride>?>?
  nodeRepairConfigOverrides,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'maxParallelNodesRepairedCount': ?maxParallelNodesRepairedCount,
      'maxParallelNodesRepairedPercentage': ?maxParallelNodesRepairedPercentage,
      'maxUnhealthyNodeThresholdCount': ?maxUnhealthyNodeThresholdCount,
      'maxUnhealthyNodeThresholdPercentage':
          ?maxUnhealthyNodeThresholdPercentage,
      'nodeRepairConfigOverrides':
          ?pulumi.Input.mapOptionalInputValue<
            List<NodeGroupNodeRepairConfigNodeRepairConfigOverride>,
            List<Map<String, dynamic>>
          >(
            nodeRepairConfigOverrides,
            (value) =>
                pulumi.Input.encodeList<
                  NodeGroupNodeRepairConfigNodeRepairConfigOverride,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      maxParallelNodesRepairedCount: pulumi.decodeOptionalInput(
        map['maxParallelNodesRepairedCount'],
        pulumi.decodeInt,
      ),
      maxParallelNodesRepairedPercentage: pulumi.decodeOptionalInput(
        map['maxParallelNodesRepairedPercentage'],
        pulumi.decodeInt,
      ),
      maxUnhealthyNodeThresholdCount: pulumi.decodeOptionalInput(
        map['maxUnhealthyNodeThresholdCount'],
        pulumi.decodeInt,
      ),
      maxUnhealthyNodeThresholdPercentage: pulumi.decodeOptionalInput(
        map['maxUnhealthyNodeThresholdPercentage'],
        pulumi.decodeInt,
      ),
      nodeRepairConfigOverrides: pulumi.decodeOptionalInput(
        map['nodeRepairConfigOverrides'],
        (value) => pulumi.decodeObjectList(
          value,
          NodeGroupNodeRepairConfigNodeRepairConfigOverride.fromMap,
        ),
      ),
    );
  }
}
