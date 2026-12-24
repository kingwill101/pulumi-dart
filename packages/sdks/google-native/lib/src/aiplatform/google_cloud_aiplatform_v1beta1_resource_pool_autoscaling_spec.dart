// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The min/max number of replicas allowed if enabling autoscaling
class const GoogleCloudAiplatformV1beta1ResourcePoolAutoscalingSpec({
  /// Optional. max replicas in the node pool, must be ≥ replica_count and &gt; min_replica_count or will throw error
  final pulumi.Input<String?>? maxReplicaCount,

  /// Optional. min replicas in the node pool, must be ≤ replica_count and &lt; max_replica_count or will throw error
  final pulumi.Input<String?>? minReplicaCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxReplicaCount': ?maxReplicaCount,
      'minReplicaCount': ?minReplicaCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxReplicaCount: pulumi.decodeOptionalInput(
        map['maxReplicaCount'],
        pulumi.decodeString,
      ),
      minReplicaCount: pulumi.decodeOptionalInput(
        map['minReplicaCount'],
        pulumi.decodeString,
      ),
    );
  }
}
