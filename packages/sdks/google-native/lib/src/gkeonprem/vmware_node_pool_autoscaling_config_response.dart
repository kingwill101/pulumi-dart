// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// NodePoolAutoscaling config for the NodePool to allow for the kubernetes to scale NodePool.
class const VmwareNodePoolAutoscalingConfigResponse({
  /// Maximum number of replicas in the NodePool.
  required final pulumi.Input<int> maxReplicas,

  /// Minimum number of replicas in the NodePool.
  required final pulumi.Input<int> minReplicas,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxReplicas': maxReplicas,
      'minReplicas': minReplicas,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxReplicas: pulumi.decodeInput(map['maxReplicas'], pulumi.decodeInt),
      minReplicas: pulumi.decodeInput(map['minReplicas'], pulumi.decodeInt),
    );
  }
}
