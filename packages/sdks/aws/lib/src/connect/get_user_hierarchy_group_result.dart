// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_user_hierarchy_group_hierarchy_path.dart';

/// Result data returned by getUserHierarchyGroup.
class const GetUserHierarchyGroupResult({
  /// ARN of the hierarchy group.
  final String? arn,
  final String? hierarchyGroupId,

  /// Block that contains information about the levels in the hierarchy group. The `hierarchyPath` block is documented below.
  final List<GetUserHierarchyGroupHierarchyPath>? hierarchyPaths,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? instanceId,

  /// Identifier of the level in the hierarchy group.
  final String? levelId,

  /// Name of the hierarchy group.
  final String? name,
  final String? region,

  /// Map of tags to assign to the hierarchy group.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'hierarchyGroupId': ?hierarchyGroupId,
      'hierarchyPaths': ?switch (hierarchyPaths) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetUserHierarchyGroupHierarchyPath,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'instanceId': ?instanceId,
      'levelId': ?levelId,
      'name': ?name,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      hierarchyGroupId: pulumi.decodeOptional(
        map['hierarchyGroupId'],
        pulumi.decodeString,
      ),
      hierarchyPaths: pulumi.decodeOptional(
        map['hierarchyPaths'],
        (value) => pulumi.decodeObjectList(
          value,
          GetUserHierarchyGroupHierarchyPath.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      instanceId: pulumi.decodeOptional(map['instanceId'], pulumi.decodeString),
      levelId: pulumi.decodeOptional(map['levelId'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
