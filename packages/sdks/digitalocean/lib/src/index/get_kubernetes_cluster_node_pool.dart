// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_kubernetes_cluster_node_pool_node.dart';
import 'get_kubernetes_cluster_node_pool_taint.dart';

class const GetKubernetesClusterNodePool({
  /// The actual number of nodes in the node pool, which is especially useful when auto-scaling is enabled.
  required final pulumi.Input<int> actualNodeCount,

  /// A boolean indicating whether auto-scaling is enabled on the node pool.
  required final pulumi.Input<bool> autoScale,
  required final pulumi.Input<String> gpuPartitionMode,

  /// A unique ID that can be used to identify and reference the node.
  required final pulumi.Input<String> id,

  /// A map of key/value pairs applied to nodes in the pool. The labels are exposed in the Kubernetes API as labels in the metadata of the corresponding [Node resources](https://kubernetes.io/docs/concepts/architecture/nodes/).
  required final pulumi.Input<Map<String, String>> labels,

  /// If auto-scaling is enabled, this represents the maximum number of nodes that the node pool can be scaled up to.
  required final pulumi.Input<int> maxNodes,

  /// If auto-scaling is enabled, this represents the minimum number of nodes that the node pool can be scaled down to.
  required final pulumi.Input<int> minNodes,

  /// The name of Kubernetes cluster.
  required final pulumi.Input<String> name,

  /// The number of Droplet instances in the node pool.
  required final pulumi.Input<int> nodeCount,

  /// A list of nodes in the pool. Each node exports the following attributes:
  required final pulumi.Input<List<GetKubernetesClusterNodePoolNode>> nodes,

  /// The slug identifier for the type of Droplet used as workers in the node pool.
  required final pulumi.Input<String> size,

  /// A list of tag names applied to the node pool.
  required final pulumi.Input<List<String>> tags,

  /// A list of taints applied to all nodes in the pool. Each taint exports the following attributes:
  required final pulumi.Input<List<GetKubernetesClusterNodePoolTaint>> taints,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actualNodeCount': actualNodeCount,
      'autoScale': autoScale,
      'gpuPartitionMode': gpuPartitionMode,
      'id': id,
      'labels': labels,
      'maxNodes': maxNodes,
      'minNodes': minNodes,
      'name': name,
      'nodeCount': nodeCount,
      'nodes':
          pulumi.Input.mapInputValue<
            List<GetKubernetesClusterNodePoolNode>,
            List<Map<String, dynamic>>
          >(
            nodes,
            (value) =>
                pulumi.Input.encodeList<
                  GetKubernetesClusterNodePoolNode,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'size': size,
      'tags': tags,
      'taints':
          pulumi.Input.mapInputValue<
            List<GetKubernetesClusterNodePoolTaint>,
            List<Map<String, dynamic>>
          >(
            taints,
            (value) =>
                pulumi.Input.encodeList<
                  GetKubernetesClusterNodePoolTaint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actualNodeCount: pulumi.decodeInput(
        map['actualNodeCount'],
        pulumi.decodeInt,
      ),
      autoScale: pulumi.decodeInput(map['autoScale'], pulumi.decodeBool),
      gpuPartitionMode: pulumi.decodeInput(
        map['gpuPartitionMode'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      labels: pulumi.decodeInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      maxNodes: pulumi.decodeInput(map['maxNodes'], pulumi.decodeInt),
      minNodes: pulumi.decodeInput(map['minNodes'], pulumi.decodeInt),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      nodeCount: pulumi.decodeInput(map['nodeCount'], pulumi.decodeInt),
      nodes: pulumi.decodeInput(
        map['nodes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetKubernetesClusterNodePoolNode.fromMap,
        ),
      ),
      size: pulumi.decodeInput(map['size'], pulumi.decodeString),
      tags: pulumi.decodeInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      taints: pulumi.decodeInput(
        map['taints'],
        (value) => pulumi.decodeObjectList(
          value,
          GetKubernetesClusterNodePoolTaint.fromMap,
        ),
      ),
    );
  }
}
