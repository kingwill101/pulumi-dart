// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'kubernetes_node_pool_node.dart';
import 'kubernetes_node_pool_taint.dart';

/// Input properties used for looking up and filtering KubernetesNodePool resources.
class const KubernetesNodePoolState({
  /// A computed field representing the actual number of nodes in the node pool, which is especially useful when auto-scaling is enabled.
  final pulumi.Input<int?>? actualNodeCount,

  /// Enable auto-scaling of the number of nodes in the node pool within the given min/max range.
  final pulumi.Input<bool?>? autoScale,

  /// The ID of the Kubernetes cluster to which the node pool is associated.
  final pulumi.Input<String?>? clusterId,

  /// The AMD GPU partition mode to use for nodes in this pool. Valid values are `AMD_PARTITION_MODE_SPX_NPS1` and `AMD_PARTITION_MODE_DPX_NPS2`. This can only be set when the pool is created.
  ///
  /// This resource supports customized create timeouts. The default timeout is 30 minutes.
  final pulumi.Input<String?>? gpuPartitionMode,

  /// A map of key/value pairs to apply to nodes in the pool. The labels are exposed in the Kubernetes API as labels in the metadata of the corresponding [Node resources](https://kubernetes.io/docs/concepts/architecture/nodes/).
  final pulumi.Input<Map<String, String>?>? labels,

  /// If auto-scaling is enabled, this represents the maximum number of nodes that the node pool can be scaled up to.
  final pulumi.Input<int?>? maxNodes,

  /// If auto-scaling is enabled, this represents the minimum number of nodes that the node pool can be scaled down to.
  final pulumi.Input<int?>? minNodes,

  /// A name for the node pool.
  final pulumi.Input<String?>? name,

  /// The number of Droplet instances in the node pool. If auto-scaling is enabled, this should only be set if the desired result is to explicitly reset the number of nodes to this value. If auto-scaling is enabled, and the node count is outside of the given min/max range, it will use the min nodes value.
  final pulumi.Input<int?>? nodeCount,

  /// A list of nodes in the pool. Each node exports the following attributes:
  final pulumi.Input<List<KubernetesNodePoolNode>?>? nodes,

  /// The slug identifier for the type of Droplet to be used as workers in the node pool.
  final pulumi.Input<dynamic>? size,

  /// A list of tag names to be applied to the Kubernetes cluster.
  final pulumi.Input<List<String>?>? tags,

  /// A list of taints applied to all nodes in the pool.
  final pulumi.Input<List<KubernetesNodePoolTaint>?>? taints,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actualNodeCount': ?actualNodeCount,
      'autoScale': ?autoScale,
      'clusterId': ?clusterId,
      'gpuPartitionMode': ?gpuPartitionMode,
      'labels': ?labels,
      'maxNodes': ?maxNodes,
      'minNodes': ?minNodes,
      'name': ?name,
      'nodeCount': ?nodeCount,
      'nodes':
          ?pulumi.Input.mapOptionalInputValue<
            List<KubernetesNodePoolNode>,
            List<Map<String, dynamic>>
          >(
            nodes,
            (value) =>
                pulumi.Input.encodeList<
                  KubernetesNodePoolNode,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'size': ?size,
      'tags': ?tags,
      'taints':
          ?pulumi.Input.mapOptionalInputValue<
            List<KubernetesNodePoolTaint>,
            List<Map<String, dynamic>>
          >(
            taints,
            (value) =>
                pulumi.Input.encodeList<
                  KubernetesNodePoolTaint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actualNodeCount: pulumi.decodeOptionalInput(
        map['actualNodeCount'],
        pulumi.decodeInt,
      ),
      autoScale: pulumi.decodeOptionalInput(
        map['autoScale'],
        pulumi.decodeBool,
      ),
      clusterId: pulumi.decodeOptionalInput(
        map['clusterId'],
        pulumi.decodeString,
      ),
      gpuPartitionMode: pulumi.decodeOptionalInput(
        map['gpuPartitionMode'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      maxNodes: pulumi.decodeOptionalInput(map['maxNodes'], pulumi.decodeInt),
      minNodes: pulumi.decodeOptionalInput(map['minNodes'], pulumi.decodeInt),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      nodeCount: pulumi.decodeOptionalInput(map['nodeCount'], pulumi.decodeInt),
      nodes: pulumi.decodeOptionalInput(
        map['nodes'],
        (value) =>
            pulumi.decodeObjectList(value, KubernetesNodePoolNode.fromMap),
      ),
      size: pulumi.decodeOptionalInput(map['size'], (value) => value),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      taints: pulumi.decodeOptionalInput(
        map['taints'],
        (value) =>
            pulumi.decodeObjectList(value, KubernetesNodePoolTaint.fromMap),
      ),
    );
  }
}
