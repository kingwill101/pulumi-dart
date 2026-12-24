// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'manual_sharding.dart';
import 'smart_sharding.dart';
import 'uniform_sharding.dart';

/// Options for enabling sharding.
class const ShardingOption({
  /// Shards test cases into the specified groups of packages, classes, and/or methods.
  final pulumi.Input<ManualSharding?>? manualSharding,

  /// Shards test based on previous test case timing records.
  final pulumi.Input<SmartSharding?>? smartSharding,

  /// Uniformly shards test cases given a total number of shards.
  final pulumi.Input<UniformSharding?>? uniformSharding,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'manualSharding':
          ?pulumi.Input.mapOptionalInputValue<
            ManualSharding,
            Map<String, dynamic>
          >(manualSharding, (value) => value.toMap()),
      'smartSharding':
          ?pulumi.Input.mapOptionalInputValue<
            SmartSharding,
            Map<String, dynamic>
          >(smartSharding, (value) => value.toMap()),
      'uniformSharding':
          ?pulumi.Input.mapOptionalInputValue<
            UniformSharding,
            Map<String, dynamic>
          >(uniformSharding, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      manualSharding: pulumi.decodeOptionalObjectInput(
        map['manualSharding'],
        ManualSharding.fromMap,
      ),
      smartSharding: pulumi.decodeOptionalObjectInput(
        map['smartSharding'],
        SmartSharding.fromMap,
      ),
      uniformSharding: pulumi.decodeOptionalObjectInput(
        map['uniformSharding'],
        UniformSharding.fromMap,
      ),
    );
  }
}
