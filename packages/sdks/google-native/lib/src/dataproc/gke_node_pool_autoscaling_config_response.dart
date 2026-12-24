// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// GkeNodePoolAutoscaling contains information the cluster autoscaler needs to adjust the size of the node pool to the current cluster usage.
class const GkeNodePoolAutoscalingConfigResponse({
  /// The maximum number of nodes in the node pool. Must be &gt;= min_node_count, and must be &gt; 0. Note: Quota must be sufficient to scale up the cluster.
  required final pulumi.Input<int> maxNodeCount,

  /// The minimum number of nodes in the node pool. Must be &gt;= 0 and &lt;= max_node_count.
  required final pulumi.Input<int> minNodeCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxNodeCount': maxNodeCount,
      'minNodeCount': minNodeCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxNodeCount: pulumi.decodeInput(map['maxNodeCount'], pulumi.decodeInt),
      minNodeCount: pulumi.decodeInput(map['minNodeCount'], pulumi.decodeInt),
    );
  }
}
