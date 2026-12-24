// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_elasticache_user_group_user_group_args_doc}
/// The set of arguments for UserGroup.
/// {@endtemplate}
/// {@macro pulumi_elasticache_user_group_user_group_args_doc}
class const UserGroupArgs({
  /// The current supported value are `redis`, `valkey` (case insensitive).
  required final pulumi.Input<String> engine,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The ID of the user group.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> userGroupId,

  /// The list of user IDs that belong to the user group.
  final pulumi.Input<List<String>?>? userIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'engine': engine,
      'region': ?region,
      'tags': ?tags,
      'userGroupId': userGroupId,
      'userIds': ?userIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      engine: pulumi.decodeInput(map['engine'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      userGroupId: pulumi.decodeInput(map['userGroupId'], pulumi.decodeString),
      userIds: pulumi.decodeOptionalInput(
        map['userIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
