// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetInstanceStateInfoUpdateInfo({
  /// Output only. Target engine version for the instance.
  required final pulumi.Input<String> targetEngineVersion,

  /// Output only. Target node type for the instance.
  required final pulumi.Input<String> targetNodeType,

  /// Output only. Target number of replica nodes per shard for the instance.
  required final pulumi.Input<int> targetReplicaCount,

  /// Output only. Target number of shards for the instance.
  required final pulumi.Input<int> targetShardCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'targetEngineVersion': targetEngineVersion,
      'targetNodeType': targetNodeType,
      'targetReplicaCount': targetReplicaCount,
      'targetShardCount': targetShardCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      targetEngineVersion: pulumi.decodeInput(
        map['targetEngineVersion'],
        pulumi.decodeString,
      ),
      targetNodeType: pulumi.decodeInput(
        map['targetNodeType'],
        pulumi.decodeString,
      ),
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
