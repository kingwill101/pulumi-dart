// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ComputeClusterScaleSettings({
  /// Maximum node count.
  required final pulumi.Input<int> maxNodeCount,

  /// Minimal node count.
  required final pulumi.Input<int> minNodeCount,

  /// Node Idle Time Before Scale Down: defines the time until the compute is shutdown when it has gone into Idle state. Is defined according to W3C XML schema standard for duration.
  required final pulumi.Input<String> scaleDownNodesAfterIdleDuration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxNodeCount': maxNodeCount,
      'minNodeCount': minNodeCount,
      'scaleDownNodesAfterIdleDuration': scaleDownNodesAfterIdleDuration,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxNodeCount: pulumi.decodeInput(map['maxNodeCount'], pulumi.decodeInt),
      minNodeCount: pulumi.decodeInput(map['minNodeCount'], pulumi.decodeInt),
      scaleDownNodesAfterIdleDuration: pulumi.decodeInput(
        map['scaleDownNodesAfterIdleDuration'],
        pulumi.decodeString,
      ),
    );
  }
}
