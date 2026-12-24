// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_shard_node.dart';

class const GetClusterShard({
  /// Name of the cluster.
  required final pulumi.Input<String> name,

  /// Set of nodes in this shard.
  required final pulumi.Input<List<GetClusterShardNode>> nodes,

  /// Number of individual nodes in this shard.
  required final pulumi.Input<int> numNodes,

  /// Keyspace for this shard. Example: `0-16383`.
  required final pulumi.Input<String> slots,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'nodes':
          pulumi.Input.mapInputValue<
            List<GetClusterShardNode>,
            List<Map<String, dynamic>>
          >(
            nodes,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterShardNode,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'numNodes': numNodes,
      'slots': slots,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      nodes: pulumi.decodeInput(
        map['nodes'],
        (value) => pulumi.decodeObjectList(value, GetClusterShardNode.fromMap),
      ),
      numNodes: pulumi.decodeInput(map['numNodes'], pulumi.decodeInt),
      slots: pulumi.decodeInput(map['slots'], pulumi.decodeString),
    );
  }
}
