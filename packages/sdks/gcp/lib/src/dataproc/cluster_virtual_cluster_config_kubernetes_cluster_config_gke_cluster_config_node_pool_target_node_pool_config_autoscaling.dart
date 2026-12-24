// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterVirtualClusterConfigKubernetesClusterConfigGkeClusterConfigNodePoolTargetNodePoolConfigAutoscaling({
  /// The maximum number of nodes in the node pool. Must be &gt;= minNodeCount, and must be &gt; 0.
  final pulumi.Input<int?>? maxNodeCount,

  /// The minimum number of nodes in the node pool. Must be &gt;= 0 and &lt;= maxNodeCount.
  final pulumi.Input<int?>? minNodeCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxNodeCount': ?maxNodeCount,
      'minNodeCount': ?minNodeCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxNodeCount: pulumi.decodeOptionalInput(
        map['maxNodeCount'],
        pulumi.decodeInt,
      ),
      minNodeCount: pulumi.decodeOptionalInput(
        map['minNodeCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
