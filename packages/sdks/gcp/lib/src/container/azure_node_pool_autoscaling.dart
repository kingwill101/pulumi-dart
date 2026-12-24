// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AzureNodePoolAutoscaling({
  /// Maximum number of nodes in the node pool. Must be &gt;= min_node_count.
  required final pulumi.Input<int> maxNodeCount,

  /// Minimum number of nodes in the node pool. Must be &gt;= 1 and &lt;= max_node_count.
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
