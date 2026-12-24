// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering PlacementGroup resources.
class const PlacementGroupState({
  /// ARN of the placement group.
  final pulumi.Input<String?>? arn,

  /// Name of the placement group.
  final pulumi.Input<String?>? name,

  /// Number of partitions to create in the placement group. Can only be specified when the `strategy` is set to `partition`. Must be at least `1`. (default is `2`).
  final pulumi.Input<int?>? partitionCount,

  /// ID of the placement group.
  final pulumi.Input<String?>? placementGroupId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// How placement groups spread instances. Can only be used when the `strategy` is set to `spread`. Can be `host` or `rack`. `host` can only be used for Outpost placement groups. Defaults to `rack`.
  final pulumi.Input<String?>? spreadLevel,

  /// Placement strategy. Can be `cluster`, `partition` or `spread`.
  final pulumi.Input<dynamic>? strategy,

  /// Key-value map of resource tags. .If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'name': ?name,
      'partitionCount': ?partitionCount,
      'placementGroupId': ?placementGroupId,
      'region': ?region,
      'spreadLevel': ?spreadLevel,
      'strategy': ?strategy,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      partitionCount: pulumi.decodeOptionalInput(
        map['partitionCount'],
        pulumi.decodeInt,
      ),
      placementGroupId: pulumi.decodeOptionalInput(
        map['placementGroupId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      spreadLevel: pulumi.decodeOptionalInput(
        map['spreadLevel'],
        pulumi.decodeString,
      ),
      strategy: pulumi.decodeOptionalInput(map['strategy'], (value) => value),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
