// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// NodePoolAutoscaling contains information required by cluster autoscaler to adjust the size of the node pool to the current cluster usage.
class const NodePoolAutoscalingResponseContainerV1beta1({
  /// Can this node pool be deleted automatically.
  required final pulumi.Input<bool> autoprovisioned,

  /// Is autoscaling enabled for this node pool.
  required final pulumi.Input<bool> enabled,

  /// Location policy used when scaling up a nodepool.
  required final pulumi.Input<String> locationPolicy,

  /// Maximum number of nodes for one location in the NodePool. Must be &gt;= min_node_count. There has to be enough quota to scale up the cluster.
  required final pulumi.Input<int> maxNodeCount,

  /// Minimum number of nodes for one location in the NodePool. Must be &gt;= 1 and &lt;= max_node_count.
  required final pulumi.Input<int> minNodeCount,

  /// Maximum number of nodes in the node pool. Must be greater than total_min_node_count. There has to be enough quota to scale up the cluster. The total_*_node_count fields are mutually exclusive with the *_node_count fields.
  required final pulumi.Input<int> totalMaxNodeCount,

  /// Minimum number of nodes in the node pool. Must be greater than 1 less than total_max_node_count. The total_*_node_count fields are mutually exclusive with the *_node_count fields.
  required final pulumi.Input<int> totalMinNodeCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoprovisioned': autoprovisioned,
      'enabled': enabled,
      'locationPolicy': locationPolicy,
      'maxNodeCount': maxNodeCount,
      'minNodeCount': minNodeCount,
      'totalMaxNodeCount': totalMaxNodeCount,
      'totalMinNodeCount': totalMinNodeCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoprovisioned: pulumi.decodeInput(
        map['autoprovisioned'],
        pulumi.decodeBool,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      locationPolicy: pulumi.decodeInput(
        map['locationPolicy'],
        pulumi.decodeString,
      ),
      maxNodeCount: pulumi.decodeInput(map['maxNodeCount'], pulumi.decodeInt),
      minNodeCount: pulumi.decodeInput(map['minNodeCount'], pulumi.decodeInt),
      totalMaxNodeCount: pulumi.decodeInput(
        map['totalMaxNodeCount'],
        pulumi.decodeInt,
      ),
      totalMinNodeCount: pulumi.decodeInput(
        map['totalMinNodeCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
