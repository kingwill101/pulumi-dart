// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'manual_sharding_response.dart';
import 'smart_sharding_response.dart';
import 'uniform_sharding_response.dart';

/// Options for enabling sharding.
class const ShardingOptionResponse({
  /// Shards test cases into the specified groups of packages, classes, and/or methods.
  required final pulumi.Input<ManualShardingResponse> manualSharding,

  /// Shards test based on previous test case timing records.
  required final pulumi.Input<SmartShardingResponse> smartSharding,

  /// Uniformly shards test cases given a total number of shards.
  required final pulumi.Input<UniformShardingResponse> uniformSharding,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'manualSharding':
          pulumi.Input.mapInputValue<
            ManualShardingResponse,
            Map<String, dynamic>
          >(manualSharding, (value) => value.toMap()),
      'smartSharding':
          pulumi.Input.mapInputValue<
            SmartShardingResponse,
            Map<String, dynamic>
          >(smartSharding, (value) => value.toMap()),
      'uniformSharding':
          pulumi.Input.mapInputValue<
            UniformShardingResponse,
            Map<String, dynamic>
          >(uniformSharding, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      manualSharding: pulumi.decodeObjectInput(
        map['manualSharding'],
        ManualShardingResponse.fromMap,
      ),
      smartSharding: pulumi.decodeObjectInput(
        map['smartSharding'],
        SmartShardingResponse.fromMap,
      ),
      uniformSharding: pulumi.decodeObjectInput(
        map['uniformSharding'],
        UniformShardingResponse.fromMap,
      ),
    );
  }
}
