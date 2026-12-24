// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InstanceStateInfoUpdateInfo({
  /// (Output)
  /// Output only. Target engine version for the instance.
  final pulumi.Input<String?>? targetEngineVersion,

  /// (Output)
  /// Output only. Target node type for the instance.
  final pulumi.Input<String?>? targetNodeType,

  /// (Output)
  /// Output only. Target number of replica nodes per shard for the instance.
  final pulumi.Input<int?>? targetReplicaCount,

  /// (Output)
  /// Output only. Target number of shards for the instance.
  final pulumi.Input<int?>? targetShardCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'targetEngineVersion': ?targetEngineVersion,
      'targetNodeType': ?targetNodeType,
      'targetReplicaCount': ?targetReplicaCount,
      'targetShardCount': ?targetShardCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      targetEngineVersion: pulumi.decodeOptionalInput(
        map['targetEngineVersion'],
        pulumi.decodeString,
      ),
      targetNodeType: pulumi.decodeOptionalInput(
        map['targetNodeType'],
        pulumi.decodeString,
      ),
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
