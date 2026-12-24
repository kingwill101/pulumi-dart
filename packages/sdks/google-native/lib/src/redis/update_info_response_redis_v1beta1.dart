// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents information about an updating cluster.
class const UpdateInfoResponseRedisV1beta1({
  /// Target number of replica nodes per shard.
  required final pulumi.Input<int> targetReplicaCount,

  /// Target number of shards for redis cluster
  required final pulumi.Input<int> targetShardCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'targetReplicaCount': targetReplicaCount,
      'targetShardCount': targetShardCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      targetReplicaCount: pulumi.decodeInput(
        map['targetReplicaCount'],
        pulumi.decodeInt,
      ),
      targetShardCount: pulumi.decodeInput(
        map['targetShardCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
