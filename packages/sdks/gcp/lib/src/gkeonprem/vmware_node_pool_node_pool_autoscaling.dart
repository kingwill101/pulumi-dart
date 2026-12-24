// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VMwareNodePoolNodePoolAutoscaling({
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
