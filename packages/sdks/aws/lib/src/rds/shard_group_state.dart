// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'shard_group_timeouts.dart';

/// Input properties used for looking up and filtering ShardGroup resources.
class const ShardGroupState({
  /// ARN of the shard group.
  final pulumi.Input<String?>? arn,

  /// Whether to create standby DB shard groups for the DB shard group. Valid values are `0` (no standby DB shard group, the default), `1` (one standby DB shard group in a different Availability Zone), and `2` (two standby DB shard groups in two different Availability Zones).
  final pulumi.Input<int?>? computeRedundancy,

  /// Name of the primary DB cluster for the DB shard group.
  final pulumi.Input<String?>? dbClusterIdentifier,

  /// Name of the DB shard group.
  final pulumi.Input<String?>? dbShardGroupIdentifier,

  /// AWS Region-unique, immutable identifier for the DB shard group.
  final pulumi.Input<String?>? dbShardGroupResourceId,

  /// Connection endpoint for the DB shard group.
  final pulumi.Input<String?>? endpoint,

  /// Maximum capacity of the DB shard group in Aurora capacity units (ACUs).
  final pulumi.Input<double?>? maxAcu,

  /// Minimum capacity of the DB shard group in Aurora capacity units (ACUs).
  final pulumi.Input<double?>? minAcu,

  /// Whether the DB shard group is publicly accessible.
  final pulumi.Input<bool?>? publiclyAccessible,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<ShardGroupTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'computeRedundancy': ?computeRedundancy,
      'dbClusterIdentifier': ?dbClusterIdentifier,
      'dbShardGroupIdentifier': ?dbShardGroupIdentifier,
      'dbShardGroupResourceId': ?dbShardGroupResourceId,
      'endpoint': ?endpoint,
      'maxAcu': ?maxAcu,
      'minAcu': ?minAcu,
      'publiclyAccessible': ?publiclyAccessible,
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            ShardGroupTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      computeRedundancy: pulumi.decodeOptionalInput(
        map['computeRedundancy'],
        pulumi.decodeInt,
      ),
      dbClusterIdentifier: pulumi.decodeOptionalInput(
        map['dbClusterIdentifier'],
        pulumi.decodeString,
      ),
      dbShardGroupIdentifier: pulumi.decodeOptionalInput(
        map['dbShardGroupIdentifier'],
        pulumi.decodeString,
      ),
      dbShardGroupResourceId: pulumi.decodeOptionalInput(
        map['dbShardGroupResourceId'],
        pulumi.decodeString,
      ),
      endpoint: pulumi.decodeOptionalInput(
        map['endpoint'],
        pulumi.decodeString,
      ),
      maxAcu: pulumi.decodeOptionalInput(map['maxAcu'], pulumi.decodeNumber),
      minAcu: pulumi.decodeOptionalInput(map['minAcu'], pulumi.decodeNumber),
      publiclyAccessible: pulumi.decodeOptionalInput(
        map['publiclyAccessible'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        ShardGroupTimeouts.fromMap,
      ),
    );
  }
}
