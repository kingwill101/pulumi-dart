// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'node_pool_autoscaling_location_policy_container_v1beta1.dart';

/// NodePoolAutoscaling contains information required by cluster autoscaler to adjust the size of the node pool to the current cluster usage.
class const NodePoolAutoscalingContainerV1beta1({
  /// Can this node pool be deleted automatically.
  final pulumi.Input<bool?>? autoprovisioned,

  /// Is autoscaling enabled for this node pool.
  final pulumi.Input<bool?>? enabled,

  /// Location policy used when scaling up a nodepool.
  final pulumi.Input<NodePoolAutoscalingLocationPolicyContainerV1beta1?>?
  locationPolicy,

  /// Maximum number of nodes for one location in the NodePool. Must be &gt;= min_node_count. There has to be enough quota to scale up the cluster.
  final pulumi.Input<int?>? maxNodeCount,

  /// Minimum number of nodes for one location in the NodePool. Must be &gt;= 1 and &lt;= max_node_count.
  final pulumi.Input<int?>? minNodeCount,

  /// Maximum number of nodes in the node pool. Must be greater than total_min_node_count. There has to be enough quota to scale up the cluster. The total_*_node_count fields are mutually exclusive with the *_node_count fields.
  final pulumi.Input<int?>? totalMaxNodeCount,

  /// Minimum number of nodes in the node pool. Must be greater than 1 less than total_max_node_count. The total_*_node_count fields are mutually exclusive with the *_node_count fields.
  final pulumi.Input<int?>? totalMinNodeCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoprovisioned': ?autoprovisioned,
      'enabled': ?enabled,
      'locationPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            NodePoolAutoscalingLocationPolicyContainerV1beta1,
            String
          >(locationPolicy, (value) => value.wireValue),
      'maxNodeCount': ?maxNodeCount,
      'minNodeCount': ?minNodeCount,
      'totalMaxNodeCount': ?totalMaxNodeCount,
      'totalMinNodeCount': ?totalMinNodeCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoprovisioned: pulumi.decodeOptionalInput(
        map['autoprovisioned'],
        pulumi.decodeBool,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      locationPolicy: pulumi.decodeEnumOptionalInput(
        map['locationPolicy'],
        NodePoolAutoscalingLocationPolicyContainerV1beta1.fromValue,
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
