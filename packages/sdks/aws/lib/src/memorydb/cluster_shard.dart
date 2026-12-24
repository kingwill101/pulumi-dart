// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_shard_node.dart';

class const ClusterShard({
  /// Name of the cluster. If omitted, the provider will assign a random, unique name. Conflicts with `namePrefix`.
  final pulumi.Input<String?>? name,

  /// Set of nodes in this shard.
  final pulumi.Input<List<ClusterShardNode>?>? nodes,

  /// Number of individual nodes in this shard.
  final pulumi.Input<int?>? numNodes,

  /// Keyspace for this shard. Example: `0-16383`.
  final pulumi.Input<String?>? slots,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'nodes':
          ?pulumi.Input.mapOptionalInputValue<
            List<ClusterShardNode>,
            List<Map<String, dynamic>>
          >(
            nodes,
            (value) =>
                pulumi.Input.encodeList<ClusterShardNode, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'numNodes': ?numNodes,
      'slots': ?slots,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      nodes: pulumi.decodeOptionalInput(
        map['nodes'],
        (value) => pulumi.decodeObjectList(value, ClusterShardNode.fromMap),
      ),
      numNodes: pulumi.decodeOptionalInput(map['numNodes'], pulumi.decodeInt),
      slots: pulumi.decodeOptionalInput(map['slots'], pulumi.decodeString),
    );
  }
}
