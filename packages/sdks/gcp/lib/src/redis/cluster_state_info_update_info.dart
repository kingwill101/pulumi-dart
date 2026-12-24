// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterStateInfoUpdateInfo({
  /// Target number of replica nodes per shard.
  final pulumi.Input<int?>? targetReplicaCount,

  /// Target number of shards for redis cluster.
  final pulumi.Input<int?>? targetShardCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'targetReplicaCount': ?targetReplicaCount,
      'targetShardCount': ?targetShardCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      targetReplicaCount: pulumi.decodeOptionalInput(
        map['targetReplicaCount'],
        pulumi.decodeInt,
      ),
      targetShardCount: pulumi.decodeOptionalInput(
        map['targetShardCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
