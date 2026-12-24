// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'test_targets_for_shard_response.dart';

/// Output only. Details about the shard.
class const ShardResponse({
  /// The estimated shard duration based on previous test case timing records, if available.
  required final pulumi.Input<String> estimatedShardDuration,

  /// The total number of shards.
  required final pulumi.Input<int> numShards,

  /// The index of the shard among all the shards.
  required final pulumi.Input<int> shardIndex,

  /// Test targets for each shard. Only set for manual sharding.
  required final pulumi.Input<TestTargetsForShardResponse> testTargetsForShard,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'estimatedShardDuration': estimatedShardDuration,
      'numShards': numShards,
      'shardIndex': shardIndex,
      'testTargetsForShard':
          pulumi.Input.mapInputValue<
            TestTargetsForShardResponse,
            Map<String, dynamic>
          >(testTargetsForShard, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      estimatedShardDuration: pulumi.decodeInput(
        map['estimatedShardDuration'],
        pulumi.decodeString,
      ),
      numShards: pulumi.decodeInput(map['numShards'], pulumi.decodeInt),
      shardIndex: pulumi.decodeInput(map['shardIndex'], pulumi.decodeInt),
      testTargetsForShard: pulumi.decodeObjectInput(
        map['testTargetsForShard'],
        TestTargetsForShardResponse.fromMap,
      ),
    );
  }
}
