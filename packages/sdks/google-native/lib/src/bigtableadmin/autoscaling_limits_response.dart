// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Limits for the number of nodes a Cluster can autoscale up/down to.
class const AutoscalingLimitsResponse({
  /// Maximum number of nodes to scale up to.
  required final pulumi.Input<int> maxServeNodes,

  /// Minimum number of nodes to scale down to.
  required final pulumi.Input<int> minServeNodes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxServeNodes': maxServeNodes,
      'minServeNodes': minServeNodes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxServeNodes: pulumi.decodeInput(map['maxServeNodes'], pulumi.decodeInt),
      minServeNodes: pulumi.decodeInput(map['minServeNodes'], pulumi.decodeInt),
    );
  }
}
