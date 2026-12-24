// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiModelDevelopmentClusterNodePoolScalingSpec({
  /// maximum size of the node pool,
  /// must be ≥ min_node_count
  final pulumi.Input<int?>? maxNodeCount,

  /// minimum size of the node pool,
  /// must be &gt;= 0 and &lt;= max_node_count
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
