// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering UserGroup resources.
class const UserGroupState({
  /// The ARN that identifies the user group.
  final pulumi.Input<String?>? arn,

  /// The current supported value are `redis`, `valkey` (case insensitive).
  final pulumi.Input<String?>? engine,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// The ID of the user group.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? userGroupId,

  /// The list of user IDs that belong to the user group.
  final pulumi.Input<List<String>?>? userIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'engine': ?engine,
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'userGroupId': ?userGroupId,
      'userIds': ?userIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      engine: pulumi.decodeOptionalInput(map['engine'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      userGroupId: pulumi.decodeOptionalInput(
        map['userGroupId'],
        pulumi.decodeString,
      ),
      userIds: pulumi.decodeOptionalInput(
        map['userIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
