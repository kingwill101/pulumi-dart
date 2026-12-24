// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterNodePoolAutoscaling({
  /// Location policy specifies the algorithm used when scaling-up the node pool. "BALANCED" - Is a best effort policy that aims to balance the sizes of available zones. "ANY" - Instructs the cluster autoscaler to prioritize utilization of unused reservations, and reduces preemption risk for Spot VMs.
  final pulumi.Input<String?>? locationPolicy,

  /// Maximum number of nodes per zone in the node pool. Must be &gt;= min_node_count. Cannot be used with total limits.
  final pulumi.Input<int?>? maxNodeCount,

  /// Minimum number of nodes per zone in the node pool. Must be &gt;=0 and &lt;= max_node_count. Cannot be used with total limits.
  final pulumi.Input<int?>? minNodeCount,

  /// Maximum number of all nodes in the node pool. Must be &gt;= total_min_node_count. Cannot be used with per zone limits.
  final pulumi.Input<int?>? totalMaxNodeCount,

  /// Minimum number of all nodes in the node pool. Must be &gt;=0 and &lt;= total_max_node_count. Cannot be used with per zone limits.
  final pulumi.Input<int?>? totalMinNodeCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'locationPolicy': ?locationPolicy,
      'maxNodeCount': ?maxNodeCount,
      'minNodeCount': ?minNodeCount,
      'totalMaxNodeCount': ?totalMaxNodeCount,
      'totalMinNodeCount': ?totalMinNodeCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      locationPolicy: pulumi.decodeOptionalInput(
        map['locationPolicy'],
        pulumi.decodeString,
      ),
      maxNodeCount: pulumi.decodeOptionalInput(
        map['maxNodeCount'],
        pulumi.decodeInt,
      ),
      minNodeCount: pulumi.decodeOptionalInput(
        map['minNodeCount'],
        pulumi.decodeInt,
      ),
      totalMaxNodeCount: pulumi.decodeOptionalInput(
        map['totalMaxNodeCount'],
        pulumi.decodeInt,
      ),
      totalMinNodeCount: pulumi.decodeOptionalInput(
        map['totalMinNodeCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
