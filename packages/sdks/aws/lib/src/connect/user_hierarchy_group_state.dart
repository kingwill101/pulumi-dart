// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'user_hierarchy_group_hierarchy_path.dart';

/// Input properties used for looking up and filtering UserHierarchyGroup resources.
class const UserHierarchyGroupState({
  /// The ARN of the hierarchy group.
  final pulumi.Input<String?>? arn,

  /// The identifier for the hierarchy group.
  final pulumi.Input<String?>? hierarchyGroupId,

  /// A block that contains information about the levels in the hierarchy group. The `hierarchyPath` block is documented below.
  final pulumi.Input<List<UserHierarchyGroupHierarchyPath>?>? hierarchyPaths,

  /// Specifies the identifier of the hosting Amazon Connect Instance.
  final pulumi.Input<String?>? instanceId,

  /// The identifier of the level in the hierarchy group.
  final pulumi.Input<String?>? levelId,

  /// The name of the user hierarchy group. Must not be more than 100 characters.
  final pulumi.Input<String?>? name,

  /// The identifier for the parent hierarchy group. The user hierarchy is created at level one if the parent group ID is null.
  final pulumi.Input<String?>? parentGroupId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Tags to apply to the hierarchy group. If configured with a provider
  /// `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'hierarchyGroupId': ?hierarchyGroupId,
      'hierarchyPaths':
          ?pulumi.Input.mapOptionalInputValue<
            List<UserHierarchyGroupHierarchyPath>,
            List<Map<String, dynamic>>
          >(
            hierarchyPaths,
            (value) =>
                pulumi.Input.encodeList<
                  UserHierarchyGroupHierarchyPath,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'instanceId': ?instanceId,
      'levelId': ?levelId,
      'name': ?name,
      'parentGroupId': ?parentGroupId,
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      hierarchyGroupId: pulumi.decodeOptionalInput(
        map['hierarchyGroupId'],
        pulumi.decodeString,
      ),
      hierarchyPaths: pulumi.decodeOptionalInput(
        map['hierarchyPaths'],
        (value) => pulumi.decodeObjectList(
          value,
          UserHierarchyGroupHierarchyPath.fromMap,
        ),
      ),
      instanceId: pulumi.decodeOptionalInput(
        map['instanceId'],
        pulumi.decodeString,
      ),
      levelId: pulumi.decodeOptionalInput(map['levelId'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parentGroupId: pulumi.decodeOptionalInput(
        map['parentGroupId'],
        pulumi.decodeString,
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
    );
  }
}
