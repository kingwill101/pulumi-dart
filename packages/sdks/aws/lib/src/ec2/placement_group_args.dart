// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ec2_placement_group_placement_group_args_doc}
/// The set of arguments for PlacementGroup.
/// {@endtemplate}
/// {@macro pulumi_ec2_placement_group_placement_group_args_doc}
class const PlacementGroupArgs({
  /// Name of the placement group.
  final pulumi.Input<String?>? name,

  /// Number of partitions to create in the placement group. Can only be specified when the `strategy` is set to `partition`. Must be at least `1`. (default is `2`).
  final pulumi.Input<int?>? partitionCount,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// How placement groups spread instances. Can only be used when the `strategy` is set to `spread`. Can be `host` or `rack`. `host` can only be used for Outpost placement groups. Defaults to `rack`.
  final pulumi.Input<String?>? spreadLevel,

  /// Placement strategy. Can be `cluster`, `partition` or `spread`.
  required final pulumi.Input<dynamic> strategy,

  /// Key-value map of resource tags. .If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'partitionCount': ?partitionCount,
      'region': ?region,
      'spreadLevel': ?spreadLevel,
      'strategy': strategy,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      partitionCount: pulumi.decodeOptionalInput(
        map['partitionCount'],
        pulumi.decodeInt,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      spreadLevel: pulumi.decodeOptionalInput(
        map['spreadLevel'],
        pulumi.decodeString,
      ),
      strategy: pulumi.decodeInput(map['strategy'], (value) => value),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
