// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_connect_get_user_hierarchy_group_get_user_hierarchy_group_args_doc}
/// Arguments for getUserHierarchyGroup.
/// {@endtemplate}
/// {@macro pulumi_connect_get_user_hierarchy_group_get_user_hierarchy_group_args_doc}
class const GetUserHierarchyGroupArgs({
  /// Returns information on a specific hierarchy group by hierarchy group ID
  final pulumi.Input<String?>? hierarchyGroupId,

  /// Reference to the hosting Amazon Connect Instance
  required final pulumi.Input<String> instanceId,

  /// Returns information on a specific hierarchy group by name
  ///
  /// &gt; **NOTE:** `instanceId` and one of either `name` or `hierarchyGroupId` is required.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags to assign to the hierarchy group.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hierarchyGroupId': ?hierarchyGroupId,
      'instanceId': instanceId,
      'name': ?name,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hierarchyGroupId: pulumi.decodeOptionalInput(
        map['hierarchyGroupId'],
        pulumi.decodeString,
      ),
      instanceId: pulumi.decodeInput(map['instanceId'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
