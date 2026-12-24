// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_groups_group.dart';

/// Result data returned by getGroups.
class const GetGroupsResult({
  /// The list of groups under the provided customer or namespace. Structure is documented below.
  final List<GetGroupsGroup>? groups,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? parent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groups': ?switch (groups) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetGroupsGroup, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'parent': ?parent,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groups: pulumi.decodeOptional(
        map['groups'],
        (value) => pulumi.decodeObjectList(value, GetGroupsGroup.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      parent: pulumi.decodeOptional(map['parent'], pulumi.decodeString),
    );
  }
}
