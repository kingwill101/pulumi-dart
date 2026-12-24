// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'kubernetes_cluster_node_pool_node.dart';
import 'kubernetes_cluster_node_pool_taint.dart';

class const KubernetesClusterNodePool({
  /// A computed field representing the actual number of nodes in the node pool, which is especially useful when auto-scaling is enabled.
  final pulumi.Input<int?>? actualNodeCount,

  /// Enable auto-scaling of the number of nodes in the node pool within the given min/max range.
  final pulumi.Input<bool?>? autoScale,

  /// The AMD GPU partition mode to use for nodes in this pool. Valid values are `AMD_PARTITION_MODE_SPX_NPS1` and `AMD_PARTITION_MODE_DPX_NPS2`. This can only be set when the pool is created.
  final pulumi.Input<String?>? gpuPartitionMode,

  /// A unique ID that can be used to identify and reference the node.
  final pulumi.Input<String?>? id,

  /// A map of key/value pairs to apply to nodes in the pool. The labels are exposed in the Kubernetes API as labels in the metadata of the corresponding [Node resources](https://kubernetes.io/docs/concepts/architecture/nodes/).
  final pulumi.Input<Map<String, String>?>? labels,

  /// If auto-scaling is enabled, this represents the maximum number of nodes that the node pool can be scaled up to.
  final pulumi.Input<int?>? maxNodes,

  /// If auto-scaling is enabled, this represents the minimum number of nodes that the node pool can be scaled down to.
  final pulumi.Input<int?>? minNodes,

  /// A name for the node pool.
  required final pulumi.Input<String> name,

  /// The number of Droplet instances in the node pool. If auto-scaling is enabled, this should only be set if the desired result is to explicitly reset the number of nodes to this value. If auto-scaling is enabled, and the node count is outside of the given min/max range, it will use the min nodes value.
  final pulumi.Input<int?>? nodeCount,

  /// A list of nodes in the pool. Each node exports the following attributes:
  final pulumi.Input<List<KubernetesClusterNodePoolNode>?>? nodes,

  /// The slug identifier for the type of Droplet to be used as workers in the node pool.
  required final pulumi.Input<String> size,

  /// A list of tag names applied to the node pool.
  final pulumi.Input<List<String>?>? tags,

  /// A block representing a taint applied to all nodes in the pool. Each taint exports the following attributes (taints must be unique by key and effect pair):
  final pulumi.Input<List<KubernetesClusterNodePoolTaint>?>? taints,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actualNodeCount': ?actualNodeCount,
      'autoScale': ?autoScale,
      'gpuPartitionMode': ?gpuPartitionMode,
      'id': ?id,
      'labels': ?labels,
      'maxNodes': ?maxNodes,
      'minNodes': ?minNodes,
      'name': name,
      'nodeCount': ?nodeCount,
      'nodes':
          ?pulumi.Input.mapOptionalInputValue<
            List<KubernetesClusterNodePoolNode>,
            List<Map<String, dynamic>>
          >(
            nodes,
            (value) =>
                pulumi.Input.encodeList<
                  KubernetesClusterNodePoolNode,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'size': size,
      'tags': ?tags,
      'taints':
          ?pulumi.Input.mapOptionalInputValue<
            List<KubernetesClusterNodePoolTaint>,
            List<Map<String, dynamic>>
          >(
            taints,
            (value) =>
                pulumi.Input.encodeList<
                  KubernetesClusterNodePoolTaint,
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
      gpuPartitionMode: pulumi.decodeOptionalInput(
        map['gpuPartitionMode'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      maxNodes: pulumi.decodeOptionalInput(map['maxNodes'], pulumi.decodeInt),
      minNodes: pulumi.decodeOptionalInput(map['minNodes'], pulumi.decodeInt),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      nodeCount: pulumi.decodeOptionalInput(map['nodeCount'], pulumi.decodeInt),
      nodes: pulumi.decodeOptionalInput(
        map['nodes'],
        (value) => pulumi.decodeObjectList(
          value,
          KubernetesClusterNodePoolNode.fromMap,
        ),
      ),
      size: pulumi.decodeInput(map['size'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      taints: pulumi.decodeOptionalInput(
        map['taints'],
        (value) => pulumi.decodeObjectList(
          value,
          KubernetesClusterNodePoolTaint.fromMap,
        ),
      ),
    );
  }
}
